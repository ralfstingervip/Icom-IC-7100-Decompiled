; ============================================================================
; Function: sub_FFF4F4A0
; Address:  0xFFF4F4A0 - 0xFFF4F4C9 (size=41 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4A32E (sub_FFF4A2C6) [Code_Near_Call]
; ============================================================================

sub_FFF4F4A0:
  ; XREF IN: 0xFFF4A32E(Code_Near_Call)
  FFF4F4A0  7EA6              push.l  r6
  FFF4F4A2  FB226FC30000      mov.l   #byte_C36F, r2  ; XREF OUT: 0x0000C36F:byte_C36F
  FFF4F4A8  754637            mov.l   #37h, r6 ; '7'
loc_FFF4F4AB:
  ; XREF IN: 0xFFF4F4BC(Code_Near_Jump)
  FFF4F4AB  5F66              movu.w  r6, r6
  FFF4F4AD  FEC625            movu.b  [r6, r2], r5
  FFF4F4B0  755520            cmp     #20h, r5 ; ' '
  FFF4F4B3  14                beq.s   loc_FFF4F4B7  ; XREF OUT: 0xFFF4F4B7:loc_FFF4F4B7
  FFF4F4B4  6216              add     #1, r6
  FFF4F4B6  08                bra.s   loc_FFF4F4BE  ; XREF OUT: 0xFFF4F4BE:loc_FFF4F4BE
loc_FFF4F4B7:
  ; XREF IN: 0xFFF4F4B3(Code_Near_Jump)
  FFF4F4B7  6106              cmp     #0, r6
  FFF4F4B9  15                beq.s   loc_FFF4F4BE  ; XREF OUT: 0xFFF4F4BE:loc_FFF4F4BE
  FFF4F4BA  6016              sub     #1, r6
  FFF4F4BC  2EEF              bra.b   loc_FFF4F4AB  ; XREF OUT: 0xFFF4F4AB:loc_FFF4F4AB
loc_FFF4F4BE:
  ; XREF IN: 0xFFF4F4B6(Code_Near_Jump), 0xFFF4F4B9(Code_Near_Jump)
  FFF4F4BE  5F66              movu.w  r6, r6
  FFF4F4C0  EF63              mov.l   r6, r3
  FFF4F4C2  7F8F              smovf
  FFF4F4C4  EF61              mov.l   r6, r1
  FFF4F4C6  3F6601            rtsd    #4, r6-r6
