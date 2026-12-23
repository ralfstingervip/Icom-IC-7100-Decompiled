; ============================================================================
; Function: sub_FFF4804F
; Address:  0xFFF4804F - 0xFFF48087 (size=56 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF491BF (sub_FFF46DA1) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF47E18 (sub_FFF47E18) [Code_Near_Call]
;   -> 0xFFF48F53 (sub_FFF48F53) [Code_Near_Call]
; ============================================================================

sub_FFF4804F:
  ; XREF IN: 0xFFF491BF(Code_Near_Call)
  FFF4804F  6E69              pushm   r6-r9
  FFF48051  5B26              movu.b  r2, r6
  FFF48053  EF62              mov.l   r6, r2
  FFF48055  EF49              mov.l   r4, r9
  FFF48057  EF17              mov.l   r1, r7
  FFF48059  39BFFD            bsr.w   sub_FFF47E18  ; XREF OUT: 0xFFF47E18:sub_FFF47E18
  FFF4805C  6608              mov.l   #0, r8
  FFF4805E  6101              cmp     #0, r1
  FFF48060  210E              bne.b   loc_FFF4806E  ; XREF OUT: 0xFFF4806E:loc_FFF4806E
  FFF48062  EF71              mov.l   r7, r1
  FFF48064  EF62              mov.l   r6, r2
  FFF48066  39ED0E            bsr.w   sub_FFF48F53  ; XREF OUT: 0xFFF48F53:sub_FFF48F53
  FFF48069  6101              cmp     #0, r1
  FFF4806B  1B                bne.s   loc_FFF4806E  ; XREF OUT: 0xFFF4806E:loc_FFF4806E
  FFF4806C  6618              mov.l   #1, r8
loc_FFF4806E:
  ; XREF IN: 0xFFF48060(Code_Near_Jump), 0xFFF4806B(Code_Near_Jump)
  FFF4806E  5895              movu.b  [r9], r5
  FFF48070  6115              cmp     #1, r5
  FFF48072  2110              bne.b   loc_FFF48082  ; XREF OUT: 0xFFF48082:loc_FFF48082
  FFF48074  FB52A6E10000      mov.l   #byte_E1A6, r5  ; XREF OUT: 0x0000E1A6:byte_E1A6
  FFF4807A  F457              btst    #7, [r5].b
  FFF4807C  1E                bne.s   loc_FFF48082  ; XREF OUT: 0xFFF48082:loc_FFF48082
  FFF4807D  F057              bset    #7, [r5].b
  FFF4807F  F89400            mov.b   #0, [r9]
loc_FFF48082:
  ; XREF IN: 0xFFF48072(Code_Near_Jump), 0xFFF4807C(Code_Near_Jump)
  FFF48082  EF81              mov.l   r8, r1
  FFF48084  3F6904            rtsd    #10h, r6-r9
