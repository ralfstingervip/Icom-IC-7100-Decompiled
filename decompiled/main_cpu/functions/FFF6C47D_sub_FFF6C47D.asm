; ============================================================================
; Function: sub_FFF6C47D
; Address:  0xFFF6C47D - 0xFFF6C4CA (size=77 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6C7DF (sub_FFF6C663) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1A9E2 (sub_FFF1A9E2) [Code_Near_Call]
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
; ============================================================================

sub_FFF6C47D:
  ; XREF IN: 0xFFF6C7DF(Code_Near_Call)
  FFF6C47D  6E67              pushm   r6-r7
  FFF6C47F  6080              sub     #8, sp
  FFF6C481  5F22              movu.w  r2, r2
  FFF6C483  EF17              mov.l   r1, r7
  FFF6C485  6601              mov.l   #0, r1
  FFF6C487  76026801          cmp     #168h, r2
  FFF6C48B  283A              bge.b   loc_FFF6C4C5  ; XREF OUT: 0xFFF6C4C5:loc_FFF6C4C5
  FFF6C48D  EF01              mov.l   sp, r1
  FFF6C48F  0553E5FA          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF6C493  EF02              mov.l   sp, r2
  FFF6C495  710104            add     #8+var_4, sp, r1
  FFF6C498  6623              mov.l   #2, r3
  FFF6C49A  0538E8FA          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF6C49E  710204            add     #8+var_4, sp, r2
  FFF6C4A1  712401            add     #1, r2, r4
  FFF6C4A4  6616              mov.l   #1, r6
loc_FFF6C4A6:
  ; XREF IN: 0xFFF6C4B5(Code_Near_Jump)
  FFF6C4A6  5845              movu.b  [r4], r5
  FFF6C4A8  755530            cmp     #30h, r5 ; '0'
  FFF6C4AB  210C              bne.b   loc_FFF6C4B7  ; XREF OUT: 0xFFF6C4B7:loc_FFF6C4B7
  FFF6C4AD  6216              add     #1, r6
  FFF6C4AF  5B66              movu.b  r6, r6
  FFF6C4B1  6214              add     #1, r4
  FFF6C4B3  6136              cmp     #3, r6
  FFF6C4B5  29F1              blt.b   loc_FFF6C4A6  ; XREF OUT: 0xFFF6C4A6:loc_FFF6C4A6
loc_FFF6C4B7:
  ; XREF IN: 0xFFF6C4AB(Code_Near_Jump)
  FFF6C4B7  6643              mov.l   #4, r3
  FFF6C4B9  4B62              add     r6, r2
  FFF6C4BB  4363              sub     r6, r3
  FFF6C4BD  EF71              mov.l   r7, r1
  FFF6C4BF  7F8F              smovf
  FFF6C4C1  6641              mov.l   #4, r1
  FFF6C4C3  4361              sub     r6, r1
loc_FFF6C4C5:
  ; XREF IN: 0xFFF6C48B(Code_Near_Jump)
  FFF6C4C5  5B11              movu.b  r1, r1
  FFF6C4C7  3F6704            rtsd    #10h, r6-r7
