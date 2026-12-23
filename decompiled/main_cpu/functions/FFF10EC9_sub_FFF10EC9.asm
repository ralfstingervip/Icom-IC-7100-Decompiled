; ============================================================================
; Function: sub_FFF10EC9
; Address:  0xFFF10EC9 - 0xFFF10EEE (size=37 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF369AA (sub_FFF3698E) [Code_Near_Call]
;   <- 0xFFF3A262 (sub_FFF3A24B) [Code_Near_Call]
;   <- 0xFFF423DA (sub_FFF423C3) [Code_Near_Call]
; ============================================================================

sub_FFF10EC9:
  ; XREF IN: 0xFFF369AA(Code_Near_Call), 0xFFF3A262(Code_Near_Call), 0xFFF423DA(Code_Near_Call)
  FFF10EC9  FB5210040000      mov.l   #byte_410, r5  ; XREF OUT: 0x00000410:byte_410
  FFF10ECF  5853              movu.b  [r5], r3
  FFF10ED1  6601              mov.l   #0, r1
  FFF10ED3  6103              cmp     #0, r3
  FFF10ED5  2018              beq.b   loc_FFF10EED  ; XREF OUT: 0xFFF10EED:loc_FFF10EED
  FFF10ED7  FB42DCDEF7FF      mov.l   #unk_FFF7DEDC, r4  ; XREF OUT: 0xFFF7DEDC:unk_FFF7DEDC
  FFF10EDD  6C43              shll    #4, r3
  FFF10EDF  4B34              add     r3, r4
  FFF10EE1  5845              movu.b  [r4], r5
  FFF10EE3  6865              shlr    #6, r5
  FFF10EE5  5B55              movu.b  r5, r5
  FFF10EE7  6125              cmp     #2, r5
  FFF10EE9  2904              blt.b   loc_FFF10EED  ; XREF OUT: 0xFFF10EED:loc_FFF10EED
  FFF10EEB  6611              mov.l   #1, r1
loc_FFF10EED:
  ; XREF IN: 0xFFF10ED5(Code_Near_Jump), 0xFFF10EE9(Code_Near_Jump)
  FFF10EED  02                rts
