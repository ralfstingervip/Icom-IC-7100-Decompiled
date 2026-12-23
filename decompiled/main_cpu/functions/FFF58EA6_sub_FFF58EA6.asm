; ============================================================================
; Function: sub_FFF58EA6
; Address:  0xFFF58EA6 - 0xFFF58ECF (size=41 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF4BF14 (sub_FFF4BE64) [Code_Near_Call]
;   <- 0xFFF4D36F (sub_FFF4D36D) [Code_Near_Jump]
;   <- 0xFFF514AA (sub_FFF514A8) [Code_Near_Jump]
;   <- 0xFFF51AF8 (sub_FFF51ABD) [Code_Near_Call]
;   <- 0xFFF57298 (sub_FFF57275) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF57B6D (sub_FFF57B6D) [Code_Near_Jump]
; ============================================================================

sub_FFF58EA6:
  ; XREF IN: 0xFFF4BF14(Code_Near_Call), 0xFFF4D36F(Code_Near_Jump), 0xFFF514AA(Code_Near_Jump), 0xFFF51AF8(Code_Near_Call), 0xFFF57298(Code_Near_Call)
  FFF58EA6  FB3299C70000      mov.l   #byte_C799, r3  ; XREF OUT: 0x0000C799:byte_C799
  FFF58EAC  5F22              movu.w  r2, r2
  FFF58EAE  FED235            movu.w  [r2, r3], r5
  FFF58EB1  FB42764A0000      mov.l   #byte_4A76, r4  ; XREF OUT: 0x00004A76:byte_4A76
  FFF58EB7  6375              mul     #7, r5
  FFF58EB9  4B54              add     r5, r4
  FFF58EBB  5845              movu.b  [r4], r5
  FFF58EBD  75552A            cmp     #2Ah, r5 ; '*'
  FFF58EC0  17                beq.s   loc_FFF58EC7  ; XREF OUT: 0xFFF58EC7:loc_FFF58EC7
  FFF58EC1  EF42              mov.l   r4, r2
  FFF58EC3  04AAECFF          bra.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
loc_FFF58EC7:
  ; XREF IN: 0xFFF58EC0(Code_Near_Jump)
  FFF58EC7  6683              mov.l   #8, r3
  FFF58EC9  754220            mov.l   #20h, r2 ; ' '
  FFF58ECC  7F88              sstr.b
  FFF58ECE  02                rts
