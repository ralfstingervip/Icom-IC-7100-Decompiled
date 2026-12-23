; ============================================================================
; Function: sub_FFF4FAB6
; Address:  0xFFF4FAB6 - 0xFFF4FAE6 (size=48 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF1192F (sub_FFF110E6) [Code_Near_Call]
;   <- 0xFFF28AC8 (sub_FFF28A97) [Code_Near_Call]
;   <- 0xFFF28B0A (sub_FFF28A97) [Code_Near_Call]
;   <- 0xFFF28B38 (sub_FFF28A97) [Code_Near_Call]
;   <- 0xFFF28B78 (sub_FFF28A97) [Code_Near_Call]
;   <- 0xFFF33ECB (sub_FFF33E95) [Code_Near_Call]
;   <- 0xFFF568F9 (sub_FFF5683D) [Code_Near_Call]
;   <- 0xFFF56981 (sub_FFF56933) [Code_Near_Call]
;   <- 0xFFF68673 (sub_FFF68448) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5AE5E (sub_FFF5AE5E) [Code_Near_Call]
;   -> 0xFFF58E4E (sub_FFF58E4E) [Code_Near_Call]
; ============================================================================

sub_FFF4FAB6:
  ; XREF IN: 0xFFF1192F(Code_Near_Call), 0xFFF28AC8(Code_Near_Call), 0xFFF28B0A(Code_Near_Call), 0xFFF28B38(Code_Near_Call), 0xFFF28B78(Code_Near_Call), 0xFFF33ECB(Code_Near_Call), 0xFFF568F9(Code_Near_Call), 0xFFF56981(Code_Near_Call), ... (+1)
  FFF4FAB6  6040              sub     #4, sp
  FFF4FAB8  E302              mov.l   r2, 4+var_4[sp]
  FFF4FABA  5805              movu.b  4+var_4[sp], r5
  FFF4FABC  6115              cmp     #1, r5
  FFF4FABE  200C              beq.b   loc_FFF4FACA  ; XREF OUT: 0xFFF4FACA:loc_FFF4FACA
  FFF4FAC0  6125              cmp     #2, r5
  FFF4FAC2  2012              beq.b   loc_FFF4FAD4  ; XREF OUT: 0xFFF4FAD4:loc_FFF4FAD4
  FFF4FAC4  6135              cmp     #3, r5
  FFF4FAC6  2016              beq.b   loc_FFF4FADC  ; XREF OUT: 0xFFF4FADC:loc_FFF4FADC
  FFF4FAC8  2E1C              bra.b   loc_FFF4FAE4  ; XREF OUT: 0xFFF4FAE4:loc_FFF4FAE4
loc_FFF4FACA:
  ; XREF IN: 0xFFF4FABE(Code_Near_Jump)
  FFF4FACA  B80D              movu.w  4+var_2[sp], r5
  FFF4FACC  5B52              movu.b  r5, r2
  FFF4FACE  0590B300          bsr.a   sub_FFF5AE5E  ; XREF OUT: 0xFFF5AE5E:sub_FFF5AE5E
  FFF4FAD2  6701              rtsd    #1
loc_FFF4FAD4:
  ; XREF IN: 0xFFF4FAC2(Code_Near_Jump)
  FFF4FAD4  B80A              movu.w  4+var_2[sp], r2
  FFF4FAD6  05789300          bsr.a   sub_FFF58E4E  ; XREF OUT: 0xFFF58E4E:sub_FFF58E4E
  FFF4FADA  6701              rtsd    #1
loc_FFF4FADC:
  ; XREF IN: 0xFFF4FAC6(Code_Near_Jump)
  FFF4FADC  754310            mov.l   #10h, r3
  FFF4FADF  754220            mov.l   #20h, r2 ; ' '
  FFF4FAE2  7F88              sstr.b
loc_FFF4FAE4:
  ; XREF IN: 0xFFF4FAC8(Code_Near_Jump)
  FFF4FAE4  6701              rtsd    #1
