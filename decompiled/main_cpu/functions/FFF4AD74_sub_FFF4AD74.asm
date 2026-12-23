; ============================================================================
; Function: sub_FFF4AD74
; Address:  0xFFF4AD74 - 0xFFF4ADB8 (size=68 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF4AE9D (sub_FFF4AE8A) [Code_Near_Call]
;   <- 0xFFF4AEDF (sub_FFF4AEBE) [Code_Near_Call]
;   <- 0xFFF4AF33 (sub_FFF4AF12) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF54E45 (sub_FFF54E45) [Code_Near_Call]
; ============================================================================

sub_FFF4AD74:
  ; XREF IN: 0xFFF4AE9D(Code_Near_Call), 0xFFF4AEDF(Code_Near_Call), 0xFFF4AF33(Code_Near_Call)
  FFF4AD74  7EA6              push.l  r6
  FFF4AD76  60C0              sub     #0Ch, sp
  FFF4AD78  EF16              mov.l   r1, r6
  FFF4AD7A  EF01              mov.l   sp, r1
  FFF4AD7C  05C9A000          bsr.a   sub_FFF54E45  ; XREF OUT: 0xFFF54E45:sub_FFF54E45
  FFF4AD80  5805              movu.b  0Ch+var_C[sp], r5
  FFF4AD82  755530            cmp     #30h, r5 ; '0'
  FFF4AD85  14                beq.s   loc_FFF4AD89  ; XREF OUT: 0xFFF4AD89:loc_FFF4AD89
  FFF4AD86  FD2065            mov.b   r5, [r6+]
loc_FFF4AD89:
  ; XREF IN: 0xFFF4AD85(Code_Near_Jump)
  FFF4AD89  B00D              movu.b  0Ch+var_B[sp], r5
  FFF4AD8B  710204            add     #0Ch+var_8, sp, r2
  FFF4AD8E  FD2065            mov.b   r5, [r6+]
  FFF4AD91  D10601            mov.w   0Ch+var_A[sp], [r6]
  FFF4AD94  6226              add     #2, r6
  FFF4AD96  75452E            mov.l   #2Eh, r5 ; '.'
  FFF4AD99  FD2065            mov.b   r5, [r6+]
  FFF4AD9C  6633              mov.l   #3, r3
  FFF4AD9E  EF61              mov.l   r6, r1
  FFF4ADA0  7F8F              smovf
  FFF4ADA2  6236              add     #3, r6
  FFF4ADA4  75452C            mov.l   #2Ch, r5 ; ','
  FFF4ADA7  FD2065            mov.b   r5, [r6+]
  FFF4ADAA  B205              movu.b  0Ch+var_4[sp], r5
  FFF4ADAC  FD2065            mov.b   r5, [r6+]
  FFF4ADAF  F8642C            mov.b   #2Ch, [r6] ; ','
  FFF4ADB2  716101            add     #1, r6, r1
  FFF4ADB5  3F6604            rtsd    #10h, r6-r6
