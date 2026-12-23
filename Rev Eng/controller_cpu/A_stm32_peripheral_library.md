# STM32 peripheral library and flash/ADC drivers used by the controller

ST's Standard Peripheral Library (F10x) routines, compiled into the boot sector (0x080018A0-0x08002454) and into the application (0x08032E48-0x08033924), plus the few board-specific
helpers built directly on them. The application calls the copies inside the bootloader rather than linking its own. Nothing here knows about the radio; it is the layer that turns register bits into calls.

## How it works
- Functions take the peripheral base address as first argument and an init structure as second, exactly as in the ST library, so names below use the ST names where the register writes match.
- Clock tree as seen by `rcc_get_clocks`: HSE = 9.8304 MHz, PLL x2, all prescalers 1, so SYSCLK = PCLK1 = PCLK2 = timer clock = 19.6608 MHz. That crystal divides exactly to 38400 baud.
- Interrupt identifiers for USART calls encode register and bit: value >> 5 picks CR1/CR2/CR3, low 5 bits the enable bit, high byte the status bit (0x0525 = RXNE, 0x0626 = TC).

| Timer | Prescaler / period | Rate | Use |
|---|---|---|---|
| TIM2 | /32, 153 then per task | about 4 kHz | RTOS round-robin time slice (file `B_`) |
| TIM3 | /32, free running | 1.63 us tick | remote-control microphone pulse decoder, input capture 1 and 2 |
| TIM4 | /1, 512 | 38.4 kHz | PWM: CH3 LCD backlight, CH4 LED brightness |
| TIM5 | /32, 154 | 3.99 kHz | starts an ADC scan |
| TIM6 | /32, 123 | 5.0 kHz | rotary encoder polling |
| SysTick | 39320 cycles | 2 ms | RTOS tick and soft timers (file `B_`) |

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x08001D44 | AHB/APB prescaler shift table `0 0 0 0 1 2 3 4 / 1 2 3 4 6 7 8 9` | `rcc_get_clocks` |
| 0x08001D54 | ADC prescaler divisors (2,4,6,8) placed just before `gpio_init`; IDA counts them as its first bytes | `rcc_get_clocks` reads there, callers use 0x08001D58 |
| GPIOE 0x0800/0x1000/0x2000/0x4000 | PE11 RX lamp, PE12 TX lamp, PE13 PBT, PE14 RIT LEDs | factory LED test (cases `1 TX`..`4 RIT`) |
| 0x40022000 / 0x40022040 | flash bank 1 / bank 2 registers of the XL-density part | flash routines |

## Interfaces
- Callers: bootloader, USART link (`A_main_cpu_link.md`), front-panel inputs (`A_front_panel_inputs.md`), LCD driver (`A_lcd_and_text_engine.md`), touch calibration storage.
- Registers touched: RCC, GPIO, AFIO, EXTI source select, USART3, TIM2-6, ADC1, DMA1 channel 1, NVIC, FLASH.

## Open questions
- None that affect behaviour. ST function names are matches by register behaviour, not recovered symbols.

## Functions
- **`0x080018A0`** `usart_deinit` (`sub_80018A0`) — USART_DeInit: pulses the RCC reset bit that belongs to the given USART1-3/UART4-5 base address. Only USART3 is ever passed. [high]
- **`0x0800192A`** `usart_init` (`sub_800192A`) — USART_Init: writes stop bits to CR2, word length/parity/mode to CR1 and flow control to CR3, then computes BRR from PCLK and the baud rate using the 25x/100 fixed-point method, with OVER8 support. [high]
- **`0x080019D4`** `usart_struct_init` (`sub_80019D4`) — Fills a USART init structure with defaults: 9600 baud, 8 bits, 1 stop, no parity, RX+TX (0x0C), no flow control. [high]
- **`0x080019EC`** `usart_cmd` (`sub_80019EC`) — Sets or clears UE (bit 13) in USART CR1. [high]
- **`0x08001A00`** `usart_it_config` (`sub_8001A00`) — USART_ITConfig: decodes the interrupt id into CR1, CR2 or CR3 plus bit number and enables or disables it. Used for RXNE (0x25) and TC (0x26) on USART3. [high]
- **`0x08001A30`** `usart_send_data` (`sub_8001A30`) — Writes 9 bits to the USART data register without checking the status. [high]
- **`0x08001A38`** `usart_receive_data` (`sub_8001A38`) — Reads the USART data register masked to 9 bits. [high]
- **`0x08001A40`** `usart_get_flag` (`sub_8001A40`) — Returns 1 when any of the requested SR flag bits is set (0x20 RXNE, 0x40 TC, 0x0E overrun/noise/framing). [high]
- **`0x08001A4E`** `usart_get_it_status` (`sub_8001A4E`) — USART_GetITStatus: returns 1 only if both the status flag (high byte of the id) and its enable bit are set. [high]
- **`0x08001A8C`** `usart_clear_it_pending` (`sub_8001A8C`) — Clears one SR flag by writing the inverted mask selected by the high byte of the interrupt id. [high]
- **`0x08001A9C`** `set_status_leds` (`sub_8001A9C`) — Drives four LEDs from the top bits of its argument: bit 7 to PE11 (RX), bit 6 to PE12 (TX), bit 5 to PE13 (PBT), bit 4 to PE14 (RIT). The names come from the factory LED test captions. [high]
- **`0x08001AF4`** `pwm_tim4_init` (`sub_8001AF4`) — Starts TIM4 as a 38.4 kHz PWM generator (period 512, PWM mode 1, preload on) with channels 3 and 4 at zero duty (with IRQs disabled during setup; leaves OC polarity uninitialised on the stack, relying on zeroed RAM). [high]
- **`0x08001B60`** `set_backlight_pwm` (`sub_8001B60`) — Writes twice the 0-255 level to TIM4 CCR3, the LCD backlight PWM (the factory test calls it `BACK LIGHT LOW/HIGH`). [high]
- **`0x08001B6C`** `gpioc_enable_pullups` (`sub_8001B6C`) — Sets output-data bits PC0-PC7, PC14 and PC15; those pins are configured as inputs with pull, so this selects pull-up. [high]
- **`0x08001BDC`** `usart3_init_38400` (`sub_8001BDC`) — Enables, resets and configures USART3 for 38400 baud 8N1, receive and transmit, then enables it. This is the link to the Main CPU, used by both boot and application. [high]
- **`0x08001C32`** `rcc_adcclk_config` (`sub_8001C32`) — Replaces the ADCPRE field (bits 15:14) of RCC_CFGR; the application selects /2. [high]
- **`0x08001C3C`** `rcc_get_clocks` (`sub_8001C3C`) — RCC_GetClocksFreq: fills a structure with SYSCLK, HCLK, PCLK1, PCLK2 and ADCCLK in Hz, from HSI 8 MHz or HSE 9.8304 MHz, PLL settings and prescaler tables. [high]
- **`0x08001CCA`** `rcc_ahb_clock_cmd` (`sub_8001CCA`) — Sets or clears peripheral clock bits in RCC_AHBENR (used for DMA1). [high]
- **`0x08001CDC`** `rcc_apb2_clock_cmd` (`sub_8001CDC`) — Sets or clears peripheral clock bits in RCC_APB2ENR (used for ADC1). [high]
- **`0x08001CEE`** `rcc_apb1_clock_cmd` (`sub_8001CEE`) — Sets or clears peripheral clock bits in RCC_APB1ENR (TIM2-6 and USART3). [high]
- **`0x08001D00`** `rcc_apb2_reset_cmd` (`sub_8001D00`) — Asserts or releases reset lines in RCC_APB2RSTR (0x4002100C). [high]
- **`0x08001D12`** `rcc_apb1_reset_cmd` (`sub_8001D12`) — Asserts or releases reset lines in RCC_APB1RSTR (0x40021010). [high]
- **`0x08001D54`** `gpio_init` (`sub_8001D54`) — GPIO_Init, whose real entry is 0x08001D58 (the first 4 bytes are the ADC divisor table). Applies mode and speed to every pin in the mask through CRL and CRH, and selects pull-down (0x28) or pull-up (0x48) with BRR/BSRR. The LCD driver uses it to turn the data bus around. [high]
- **`0x08001E1E`** `gpio_struct_init` (`sub_8001E1E`) — Default GPIO init structure: all pins, 2 MHz, floating input (mode 4). [high]
- **`0x08001E2E`** `gpio_read_input_bit` (`sub_8001E2E`) — Returns 1 if any masked bit of the port's IDR is high (touch pen-down on PC10, microphone line PA12). [high]
- **`0x08001E3E`** `gpio_read_input_port` (`sub_8001E3E`) — Returns the whole 16-bit input data register of a port. [high]
- **`0x08001E44`** `gpio_read_output_bit` (`sub_8001E44`) — Returns 1 if a masked bit is set in the port's output latch ODR (offset 12), not the pin. [high]
- **`0x08001E54`** `gpio_set_bits` (`sub_8001E54`) — Writes the mask to BSRR, driving those pins high. [high]
- **`0x08001E58`** `gpio_reset_bits` (`sub_8001E58`) — Writes the mask to BRR, driving those pins low. [high]
- **`0x08001E5C`** `gpio_write_bit` (`sub_8001E5C`) — Sets the pin through BSRR when a3 is non-zero, else clears it through BRR. [high]
- **`0x08001E66`** `gpio_exti_line_config` (`sub_8001E66`) — Routes EXTI line a2 to port a1 in the AFIO_EXTICR registers; used to put lines 0 and 1 on port D (main dial). [high]
- **`0x08001E90`** `tim_deinit` (`sub_8001E90`) — TIM_DeInit: resets the timer given by base address (TIM1-14 and TIM15-17 addresses are recognised) through the APB1 or APB2 reset register. [high]
- **`0x0800203C`** `tim_time_base_init` (`sub_800203C`) — TIM_TimeBaseInit: writes counter mode, clock division, period ARR, prescaler PSC and, for advanced timers, repetition count, then forces an update event. [high]
- **`0x080020CA`** `tim_oc3_init` (`sub_80020CA`) — TIM_OC3Init: programs output-compare mode, polarity, enable and pulse for channel 3 (CCMR2 low half, CCER bits 8-11, CCR3), with complementary outputs for TIM1/TIM8. [high]
- **`0x0800213C`** `tim_oc4_init` (`sub_800213C`) — TIM_OC4Init: same for channel 4 (CCMR2 high half, CCR4). Its tail, which writes the CCER bits, is shared with 0x08002136 in `tim_oc3_init`, hence the JUMPOUT in the C. [high]
- **`0x08002192`** `tim_ic_init` (`sub_8002192`) — TIM_ICInit: sets polarity, input selection, filter and prescaler for capture channel 1, 2, 3 or 4; channels 1 and 2 go through helper functions, 3 and 4 are inline. [high]
- **`0x080022AE`** `tim_time_base_struct_init` (`sub_80022AE`) — Default time-base structure: period 0xFFFF, prescaler 0, up-counting, repetition 0. [high]
- **`0x080022C0`** `tim_cmd` (`sub_80022C0`) — Sets or clears CEN (bit 0) in the timer's CR1. [high]
- **`0x080022D4`** `tim_it_config` (`sub_80022D4`) — Enables or disables timer interrupt sources in DIER (update = 1, capture 1 = 2). [high]
- **`0x080022E4`** `tim_select_input_trigger_ti1fp1` (`sub_80022E4`) — TIM_SelectInputTrigger: clears the TS field of SMCR (mask 0xFF8F) and jumps into the last instructions of `tim_select_slave_mode` to OR in the new trigger. [high]
- **`0x08002300`** `tim_oc3_preload_config` (`sub_8002300`) — Replaces OC3PE (bit 3) in CCMR2; its last instructions also finish `tim_set_ic3_prescaler`. [high]
- **`0x0800230E`** `tim_oc4_preload_config` (`sub_800230E`) — Replaces OC4PE (bit 11) in CCMR2 from a value given in low-byte position. [high]
- **`0x0800231E`** `tim_update_request_config` (`sub_800231E`) — Sets or clears URS (bit 2) in CR1, so only counter overflow raises update interrupts. [high]
- **`0x08002332`** `tim_select_slave_mode` (`sub_8002332`) — Writes the SMS field (bits 2:0) of SMCR; the microphone timer uses 4 = reset mode. [high]
- **`0x08002346`** `tim_set_counter` (`sub_8002346`) — Stores a value in the timer's CNT register (offset 0x24). [high]
- **`0x0800234A`** `tim_set_autoreload` (`sub_800234A`) — Stores a value in ARR (offset 0x2C); the scheduler uses it to give each task its own slice length. [high]
- **`0x08002352`** `tim_set_compare4` (`sub_8002352`) — Stores a value in CCR4 (offset 0x40), the LED brightness duty. [high]
- **`0x08002358`** `tim_set_ic1_prescaler` (`sub_8002358`) — Replaces IC1PSC (bits 3:2) in CCMR1. [high]
- **`0x08002366`** `tim_set_ic2_prescaler` (`sub_8002366`) — Replaces IC2PSC (bits 11:10) in CCMR1. [high]
- **`0x08002374`** `tim_set_ic3_prescaler` (`sub_8002374`) — Clears IC3PSC (bits 3:2) in CCMR2 and jumps into the shared OR-and-store tail at 0x08002308. [high]
- **`0x08002382`** `tim_set_ic4_prescaler` (`sub_8002382`) — Clears IC4PSC (bits 11:10) in CCMR2 and jumps into the shared tail at 0x08002316. [high]
- **`0x08002390`** `tim_get_capture1` (`sub_8002390`) — Returns CCR1 (offset 0x34): pulse period of the microphone signal. [high]
- **`0x08002394`** `tim_get_capture2` (`sub_8002394`) — Returns CCR2 (offset 0x38): active pulse width of the microphone signal. [high]
- **`0x08002398`** `tim_get_flag_status` (`sub_8002398`) — Returns 1 if a masked timer SR flag is set. [high]
- **`0x080023A6`** `tim_clear_flag` (`sub_80023A6`) — Two-byte branch into `tim_clear_it_pending` (0x080023AA); TIM_ClearFlag shares that body. [high]
- **`0x080023A8`** `tim_clear_it_pending` (`sub_80023A8`) — Writes the inverted mask to the timer SR to acknowledge an interrupt. [high]
- **`0x080023B0`** `tim_ti1_config` (`sub_80023B0`) — Capture channel 1 setup helper: disables CC1, writes input selection and filter in CCMR1, sets polarity and re-enables CC1 in CCER. [high]
- **`0x08002454`** `tim_ti2_config` (`sub_8002454`) — Capture channel 2 setup helper, working on the upper half of CCMR1 and CCER bits 4-7. [high]
- **`0x08032E48`** `flash_unlock` (`sub_8032E48`) — Application copy of the unlock sequence for both banks, run before storing touch calibration. [high]
- **`0x08032E5E`** `flash_lock` (`sub_8032E5E`) — Application copy of the lock sequence, run after the calibration block is written. [high]
- **`0x08032E74`** `flash_erase_page` (`sub_8032E74`) — Erases the 2 KB page that contains a1, in bank 1 or bank 2; called with 0x080BF800, the calibration page. Returns 4 on success, 5 on timeout. [high]
- **`0x08032EE8`** `flash_program_word` (`sub_8032EE8`) — Programs a 32-bit word as two half-words, waiting after each. Handles a word that straddles the bank boundary at 0x0807FFFE. Writes the 16-byte calibration signature. [high]
- **`0x08032FE4`** `flash_program_halfword` (`sub_8032FE4`) — Programs one 16-bit value in the proper bank with a 0x2000-poll timeout; used for the eight calibration readings. [high]
- **`0x08033040`** `flash_status_bank1` (`sub_8033040`) — Application copy of the FLASH_SR decoder (1 busy, 2 program error, 3 protected, 4 done). [high]
- **`0x08033062`** `flash_status_bank2` (`sub_8033062`) — Application copy of the FLASH_SR2 decoder with the same result codes. [high]
- **`0x080330B0`** `flash_wait_last_op` (`sub_80330B0`) — FLASH_WaitForLastOperation: polls the bank 1 status until not busy, returns 5 if the count runs out. [high]
- **`0x080330CC`** `flash_wait_bank1` (`sub_80330CC`) — Bank 1 specific wait, functionally equal to `flash_wait_last_op` but with a signed-byte result. [high]
- **`0x080330EC`** `flash_wait_bank2` (`sub_80330EC`) — Waits on the bank 2 status register, returning its code or 5. [high]
- **`0x08033670`** `dma_deinit` (`sub_8033670`) — DMA_DeInit: disables a DMA channel, zeroes its CCR, CNDTR, CPAR and CMAR, and clears its four flags in IFCR of DMA1 (7 channels) or DMA2 (5 channels). [high]
- **`0x08033740`** `dma_init` (`sub_8033740`) — DMA_Init: merges direction, mode, increments, sizes and priority into CCR and loads count, peripheral address and memory address. Here: ADC1->DR to 0x20001E14, 7 half-words, circular. [high]
- **`0x08033776`** `dma_cmd` (`sub_8033776`) — Sets or clears EN (bit 0) in a DMA channel's CCR. [high]
- **`0x080337C8`** `adc_init` (`sub_80337C8`) — ADC_Init: scan and dual mode in CR1, continuous mode, external trigger and alignment in CR2, and conversion count in SQR1. [high]
- **`0x08033808`** `adc_cmd` (`sub_8033808`) — Sets or clears ADON (bit 0) in ADC CR2. [high]
- **`0x0803381A`** `adc_dma_cmd` (`sub_803381A`) — Sets or clears the DMA request bit (0x100) in ADC CR2. [high]
- **`0x0803382E`** `adc_it_config` (`sub_803382E`) — Enables or disables ADC interrupts in CR1; called with id 0x220, i.e. EOCIE. [high]
- **`0x08033840`** `adc_reset_calibration` (`sub_8033840`) — Sets RSTCAL (bit 3) in ADC CR2 to restart the calibration registers. [high]
- **`0x0803384A`** `adc_get_reset_calibration_status` (`sub_803384A`) — Extracts RSTCAL (bit 3) of CR2 and jumps to the shared return at 0x08033862 that masks it to 0 or 1. [high]
- **`0x08033852`** `adc_start_calibration` (`sub_8033852`) — Sets CAL (bit 2) in ADC CR2. [high]
- **`0x0803385C`** `adc_get_calibration_status` (`sub_803385C`) — Returns the CAL bit of CR2, 1 while calibration is still running. [high]
- **`0x08033868`** `adc_software_start` (`sub_8033868`) — Sets EXTTRIG and SWSTART (0x500000) in CR2 to launch a scan of the seven channels, or clears them. [high]
- **`0x0803387A`** `adc_disc_mode_count` (`sub_803387A`) — Writes the discontinuous-mode channel count minus one to CR1 bits 15:13 (7 channels). [high]
- **`0x0803388A`** `adc_disc_mode_cmd` (`sub_803388A`) — Sets or clears DISCEN (bit 11) in ADC CR1. [high]
- **`0x0803389C`** `adc_regular_channel_config` (`sub_803389C`) — Puts channel a2 at sequence rank a3 (SQR1-3) with sample time code a4 (SMPR1/2). Channels 0-3, 7, 8 and 9 are used with 71.5-cycle sampling. [high]
- **`0x08033924`** `nvic_init` (`sub_8033924`) — NVIC_Init: from {IRQ, preemption priority, sub-priority, enable}, computes the priority byte for the current priority grouping and enables the interrupt, or disables it when enable is 0. [high]
