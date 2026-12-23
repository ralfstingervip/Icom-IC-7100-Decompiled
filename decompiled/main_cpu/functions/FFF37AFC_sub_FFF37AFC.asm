; ============================================================================
; Function: sub_FFF37AFC
; Address:  0xFFF37AFC - 0xFFF37B27 (size=43 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF38884 (sub_FFF38880) [Code_Near_Call]
;   <- 0xFFF388F1 (sub_FFF388ED) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF2B2D0 (sub_FFF2B2D0) [Code_Near_Call]
;   -> 0xFFF4D1E5 (sub_FFF4D1E5) [Code_Near_Call]
;   -> 0xFFF4D23C (sub_FFF4D23C) [Code_Near_Call]
;   -> 0xFFF53EA4 (sub_FFF53EA4) [Code_Near_Call]
; ============================================================================

sub_FFF37AFC:
  ; XREF IN: 0xFFF38884(Code_Near_Call), 0xFFF388F1(Code_Near_Call)
  FFF37AFC  7EA6              push.l  r6
  FFF37AFE  05D237FF          bsr.a   sub_FFF2B2D0  ; XREF OUT: 0xFFF2B2D0:sub_FFF2B2D0
  FFF37B02  6101              cmp     #0, r1
  FFF37B04  2019              beq.b   loc_FFF37B1D  ; XREF OUT: 0xFFF37B1D:loc_FFF37B1D
  FFF37B06  05DF5601          bsr.a   sub_FFF4D1E5  ; XREF OUT: 0xFFF4D1E5:sub_FFF4D1E5
  FFF37B0A  6121              cmp     #2, r1
  FFF37B0C  2111              bne.b   loc_FFF37B1D  ; XREF OUT: 0xFFF37B1D:loc_FFF37B1D
  FFF37B0E  6621              mov.l   #2, r1
  FFF37B10  052C5701          bsr.a   sub_FFF4D23C  ; XREF OUT: 0xFFF4D23C:sub_FFF4D23C
  FFF37B14  EF16              mov.l   r1, r6
  FFF37B16  058EC301          bsr.a   sub_FFF53EA4  ; XREF OUT: 0xFFF53EA4:sub_FFF53EA4
  FFF37B1A  4716              cmp     r1, r6
  FFF37B1C  16                beq.s   loc_FFF37B22  ; XREF OUT: 0xFFF37B22:loc_FFF37B22
loc_FFF37B1D:
  ; XREF IN: 0xFFF37B04(Code_Near_Jump), 0xFFF37B0C(Code_Near_Jump)
  FFF37B1D  6611              mov.l   #1, r1
  FFF37B1F  3F6601            rtsd    #4, r6-r6
loc_FFF37B22:
  ; XREF IN: 0xFFF37B1C(Code_Near_Jump)
  FFF37B22  6601              mov.l   #0, r1
  FFF37B24  3F6601            rtsd    #4, r6-r6
