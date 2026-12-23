; ============================================================================
; Function: sub_FFF45F56
; Address:  0xFFF45F56 - 0xFFF45F85 (size=47 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF063B1 (sub_FFF063A0) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF45EE3 (sub_FFF45EE3) [Code_Near_Call]
;   -> 0xFFF45F0B (sub_FFF45F0B) [Code_Near_Call]
; ============================================================================

sub_FFF45F56:
  ; XREF IN: 0xFFF063B1(Code_Near_Call)
  FFF45F56  7EA6              push.l  r6
  FFF45F58  6080              sub     #8, sp
  FFF45F5A  F8029333C104      mov.l   #4C13393h, 8+var_8[sp]
  FFF45F60  3C04FF            mov.b   #-1, 8+var_4[sp]
  FFF45F63  EF01              mov.l   sp, r1
  FFF45F65  6652              mov.l   #5, r2
  FFF45F67  397CFF            bsr.w   sub_FFF45EE3  ; XREF OUT: 0xFFF45EE3:sub_FFF45EE3
  FFF45F6A  EF01              mov.l   sp, r1
  FFF45F6C  FB2A1027          mov.l   #2710h, r2
  FFF45F70  399BFF            bsr.w   sub_FFF45F0B  ; XREF OUT: 0xFFF45F0B:sub_FFF45F0B
  FFF45F73  6616              mov.l   #1, r6
  FFF45F75  6101              cmp     #0, r1
  FFF45F77  19                bne.s   loc_FFF45F80  ; XREF OUT: 0xFFF45F80:loc_FFF45F80
  FFF45F78  5805              movu.b  8+var_8[sp], r5
  FFF45F7A  7555C1            cmp     #-3Fh, r5
  FFF45F7D  1B                bne.s   loc_FFF45F80  ; XREF OUT: 0xFFF45F80:loc_FFF45F80
  FFF45F7E  6606              mov.l   #0, r6
loc_FFF45F80:
  ; XREF IN: 0xFFF45F77(Code_Near_Jump), 0xFFF45F7D(Code_Near_Jump)
  FFF45F80  EF61              mov.l   r6, r1
  FFF45F82  3F6603            rtsd    #0Ch, r6-r6
