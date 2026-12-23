; ============================================================================
; Function: isr_INT0
; Address:  0x00016DCB - 0x00016DFD (size=50 bytes, chunks=1)
; ============================================================================

isr_INT0:
  00016DCB  F406F91F98        and     #0F91Fh, mmap(@ST1_55)  ; XREF OUT: 0x00000006:MMR_ST1_55
  00016DD0  F506410098        or      #4100h, mmap(@ST1_55)  ; XREF OUT: 0x00000006:MMR_ST1_55
  00016DD5  46F5              bset    ARMS
  00016DD7  4604              bclr    AR0LC
  00016DD9  4614              bclr    AR1LC
  00016DDB  4624              bclr    AR2LC
  00016DDD  4634              bclr    AR3LC
  00016DDF  4644              bclr    AR4LC
  00016DE1  4654              bclr    AR5LC
  00016DE3  4664              bclr    AR6LC
  00016DE5  4674              bclr    AR7LC
  00016DE7  4684              bclr    CDPLC
  00016DE9  B50898            psh     mmap(@ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  00016DEC  E63101004A49      mov     #1, *(#word_9492)  ; XREF OUT: 0x00009492:word_9492
  00016DF2  BB0898            pop     mmap(@ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  00016DF5  20                nop
  00016DF6  20                nop
  00016DF7  20                nop
  00016DF8  20                nop
  00016DF9  20                nop
  00016DFA  20                nop
  00016DFB  4805              reti
