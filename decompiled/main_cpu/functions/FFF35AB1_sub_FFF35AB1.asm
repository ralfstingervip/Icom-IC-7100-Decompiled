; ============================================================================
; Function: sub_FFF35AB1
; Address:  0xFFF35AB1 - 0xFFF35ACD (size=28 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF35A7C (sub_FFF359DB) [Code_Near_Call]
;   <- 0xFFF35A83 (sub_FFF359DB) [Code_Near_Call]
; ============================================================================

sub_FFF35AB1:
  ; XREF IN: 0xFFF35A7C(Code_Near_Call), 0xFFF35A83(Code_Near_Call)
  FFF35AB1  FB427DC9F9FF      mov.l   #unk_FFF9C97D, r4  ; XREF OUT: 0xFFF9C97D:unk_FFF9C97D
  FFF35AB7  6603              mov.l   #0, r3
  FFF35AB9  5B11              movu.b  r1, r1
loc_FFF35ABB:
  ; XREF IN: 0xFFF35AC8(Code_Near_Jump)
  FFF35ABB  FD3845            movu.b  [r4+], r5
  FFF35ABE  4751              cmp     r5, r1
  FFF35AC0  290A              blt.b   loc_FFF35ACA  ; XREF OUT: 0xFFF35ACA:loc_FFF35ACA
  FFF35AC2  6213              add     #1, r3
  FFF35AC4  5B33              movu.b  r3, r3
  FFF35AC6  6143              cmp     #4, r3
  FFF35AC8  23F3              bltu.b  loc_FFF35ABB  ; XREF OUT: 0xFFF35ABB:loc_FFF35ABB
loc_FFF35ACA:
  ; XREF IN: 0xFFF35AC0(Code_Near_Jump)
  FFF35ACA  EF31              mov.l   r3, r1
  FFF35ACC  02                rts
