; ============================================================================
; Function: sub_FFF570FC
; Address:  0xFFF570FC - 0xFFF57144 (size=72 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF4D8CD (sub_FFF4D8B5) [Code_Near_Call]
;   <- 0xFFF4DA14 (sub_FFF4D9CC) [Code_Near_Call]
;   <- 0xFFF577A4 (sub_FFF4D2AB) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF5AE91 (sub_FFF5AE91) [Code_Near_Call]
;   -> 0xFFF5AEE3 (sub_FFF5AEE3) [Code_Near_Call]
;   -> 0xFFF1ADA0 (sub_FFF1ADA0) [Code_Near_Call]
; ============================================================================

sub_FFF570FC:
  ; XREF IN: 0xFFF4D8CD(Code_Near_Call), 0xFFF4DA14(Code_Near_Call), 0xFFF577A4(Code_Near_Call)
  FFF570FC  6E6B              pushm   r6-r11
  FFF570FE  EF19              mov.l   r1, r9
  FFF57100  6601              mov.l   #0, r1
  FFF57102  EF2A              mov.l   r2, r10
  FFF57104  EF36              mov.l   r3, r6
  FFF57106  EF47              mov.l   r4, r7
  FFF57108  05893D00          bsr.a   sub_FFF5AE91  ; XREF OUT: 0xFFF5AE91:sub_FFF5AE91
  FFF5710C  6608              mov.l   #0, r8
  FFF5710E  6101              cmp     #0, r1
  FFF57110  202F              beq.b   loc_FFF5713F  ; XREF OUT: 0xFFF5713F:loc_FFF5713F
  FFF57112  6011              sub     #1, r1
  FFF57114  5B6B              movu.b  r6, r11
  FFF57116  5B16              movu.b  r1, r6
  FFF57118  5B77              movu.b  r7, r7
loc_FFF5711A:
  ; XREF IN: 0xFFF5713A(Code_Near_Jump)
  FFF5711A  610B              cmp     #0, r11
  FFF5711C  2121              bne.b   loc_FFF5713D  ; XREF OUT: 0xFFF5713D:loc_FFF5713D
  FFF5711E  5891              movu.b  [r9], r1
  FFF57120  05C33D00          bsr.a   sub_FFF5AEE3  ; XREF OUT: 0xFFF5AEE3:sub_FFF5AEE3
  FFF57124  6101              cmp     #0, r1
  FFF57126  2017              beq.b   loc_FFF5713D  ; XREF OUT: 0xFFF5713D:loc_FFF5713D
  FFF57128  5891              movu.b  [r9], r1
  FFF5712A  6602              mov.l   #0, r2
  FFF5712C  EF63              mov.l   r6, r3
  FFF5712E  EF74              mov.l   r7, r4
  FFF57130  05703CFC          bsr.a   sub_FFF1ADA0  ; XREF OUT: 0xFFF1ADA0:sub_FFF1ADA0
  FFF57134  C391              mov.b   r1, [r9]
  FFF57136  5B15              movu.b  r1, r5
  FFF57138  44A5              cmp     [r10], r5
  FFF5713A  21E0              bne.b   loc_FFF5711A  ; XREF OUT: 0xFFF5711A:loc_FFF5711A
  FFF5713C  0B                bra.s   loc_FFF5713F  ; XREF OUT: 0xFFF5713F:loc_FFF5713F
loc_FFF5713D:
  ; XREF IN: 0xFFF5711C(Code_Near_Jump), 0xFFF57126(Code_Near_Jump)
  FFF5713D  6618              mov.l   #1, r8
loc_FFF5713F:
  ; XREF IN: 0xFFF57110(Code_Near_Jump), 0xFFF5713C(Code_Near_Jump)
  FFF5713F  EF81              mov.l   r8, r1
  FFF57141  3F6B06            rtsd    #18h, r6-r11
