; ============================================================================
; Function: sub_FFF1D88D
; Address:  0xFFF1D88D - 0xFFF1D8B4 (size=39 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF1D904 (sub_FFF1D8CA) [Code_Near_Call]
;   <- 0xFFF1DA8B (sub_FFF1DA7C) [Code_Near_Call]
;   <- 0xFFF25033 (sub_FFF2501F) [Code_Near_Call]
; ============================================================================

sub_FFF1D88D:
  ; XREF IN: 0xFFF1D904(Code_Near_Call), 0xFFF1DA8B(Code_Near_Call), 0xFFF25033(Code_Near_Call)
  FFF1D88D  5B11              movu.b  r1, r1
  FFF1D88F  7551FF            cmp     #-1, r1
  FFF1D892  1E                bne.s   loc_FFF1D898  ; XREF OUT: 0xFFF1D898:loc_FFF1D898
  FFF1D893  7541FF            mov.l   #-1, r1
  FFF1D896  2E1B              bra.b   loc_FFF1D8B1  ; XREF OUT: 0xFFF1D8B1:loc_FFF1D8B1
loc_FFF1D898:
  ; XREF IN: 0xFFF1D892(Code_Near_Jump)
  FFF1D898  6603              mov.l   #0, r3
  FFF1D89A  FB424BB5F9FF      mov.l   #unk_FFF9B54B, r4  ; XREF OUT: 0xFFF9B54B:unk_FFF9B54B
loc_FFF1D8A0:
  ; XREF IN: 0xFFF1D8AC(Code_Near_Jump)
  FFF1D8A0  4441              cmp     [r4], r1
  FFF1D8A2  290C              blt.b   loc_FFF1D8AE  ; XREF OUT: 0xFFF1D8AE:loc_FFF1D8AE
  FFF1D8A4  6213              add     #1, r3
  FFF1D8A6  5B33              movu.b  r3, r3
  FFF1D8A8  6214              add     #1, r4
  FFF1D8AA  6163              cmp     #6, r3
  FFF1D8AC  29F4              blt.b   loc_FFF1D8A0  ; XREF OUT: 0xFFF1D8A0:loc_FFF1D8A0
loc_FFF1D8AE:
  ; XREF IN: 0xFFF1D8A2(Code_Near_Jump)
  FFF1D8AE  7131FF            add     #-1, r3, r1
loc_FFF1D8B1:
  ; XREF IN: 0xFFF1D896(Code_Near_Jump)
  FFF1D8B1  5B11              movu.b  r1, r1
  FFF1D8B3  02                rts
