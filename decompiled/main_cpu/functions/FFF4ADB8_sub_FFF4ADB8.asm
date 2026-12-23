; ============================================================================
; Function: sub_FFF4ADB8
; Address:  0xFFF4ADB8 - 0xFFF4AE0A (size=82 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF4AEA0 (sub_FFF4AE8A) [Code_Near_Call]
;   <- 0xFFF4AEE2 (sub_FFF4AEBE) [Code_Near_Call]
;   <- 0xFFF4AF36 (sub_FFF4AF12) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF54E4F (sub_FFF54E4F) [Code_Near_Call]
; ============================================================================

sub_FFF4ADB8:
  ; XREF IN: 0xFFF4AEA0(Code_Near_Call), 0xFFF4AEE2(Code_Near_Call), 0xFFF4AF36(Code_Near_Call)
  FFF4ADB8  7EA6              push.l  r6
  FFF4ADBA  60C0              sub     #0Ch, sp
  FFF4ADBC  EF16              mov.l   r1, r6
  FFF4ADBE  EF01              mov.l   sp, r1
  FFF4ADC0  058FA000          bsr.a   sub_FFF54E4F  ; XREF OUT: 0xFFF54E4F:sub_FFF54E4F
  FFF4ADC4  5805              movu.b  0Ch+var_C[sp], r5
  FFF4ADC6  755530            cmp     #30h, r5 ; '0'
  FFF4ADC9  17                beq.s   loc_FFF4ADD0  ; XREF OUT: 0xFFF4ADD0:loc_FFF4ADD0
  FFF4ADCA  FD2065            mov.b   r5, [r6+]
  FFF4ADCD  B00D              movu.b  0Ch+var_B[sp], r5
  FFF4ADCF  0F                bra.s   loc_FFF4ADD6  ; XREF OUT: 0xFFF4ADD6:loc_FFF4ADD6
loc_FFF4ADD0:
  ; XREF IN: 0xFFF4ADC9(Code_Near_Jump)
  FFF4ADD0  B00D              movu.b  0Ch+var_B[sp], r5
  FFF4ADD2  755530            cmp     #30h, r5 ; '0'
  FFF4ADD5  14                beq.s   loc_FFF4ADD9  ; XREF OUT: 0xFFF4ADD9:loc_FFF4ADD9
loc_FFF4ADD6:
  ; XREF IN: 0xFFF4ADCF(Code_Near_Jump)
  FFF4ADD6  FD2065            mov.b   r5, [r6+]
loc_FFF4ADD9:
  ; XREF IN: 0xFFF4ADD5(Code_Near_Jump)
  FFF4ADD9  B085              movu.b  0Ch+var_A[sp], r5
  FFF4ADDB  710403            add     #0Ch+var_9, sp, r4
  FFF4ADDE  FD2065            mov.b   r5, [r6+]
  FFF4ADE1  D046              mov.w   [r4], [r6]
  FFF4ADE3  6226              add     #2, r6
  FFF4ADE5  75452E            mov.l   #2Eh, r5 ; '.'
  FFF4ADE8  FD2065            mov.b   r5, [r6+]
  FFF4ADEB  710205            add     #0Ch+var_7, sp, r2
  FFF4ADEE  6633              mov.l   #3, r3
  FFF4ADF0  EF61              mov.l   r6, r1
  FFF4ADF2  7F8F              smovf
  FFF4ADF4  6236              add     #3, r6
  FFF4ADF6  75452C            mov.l   #2Ch, r5 ; ','
  FFF4ADF9  FD2065            mov.b   r5, [r6+]
  FFF4ADFC  B20D              movu.b  0Ch+var_3[sp], r5
  FFF4ADFE  FD2065            mov.b   r5, [r6+]
  FFF4AE01  F8642C            mov.b   #2Ch, [r6] ; ','
  FFF4AE04  716101            add     #1, r6, r1
  FFF4AE07  3F6604            rtsd    #10h, r6-r6
