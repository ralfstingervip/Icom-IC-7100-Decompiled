; ============================================================================
; Function: sub_FFF5B46D
; Address:  0xFFF5B46D - 0xFFF5B47E (size=17 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF5B1E4 (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5B231 (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5B27E (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5B2CB (sub_FFF5B1A0) [Code_Near_Call]
;   <- 0xFFF5C83A (sub_FFF5C7D2) [Code_Near_Call]
;   <- 0xFFF5C890 (sub_FFF5C7D2) [Code_Near_Call]
; ============================================================================

sub_FFF5B46D:
  ; XREF IN: 0xFFF5B1E4(Code_Near_Call), 0xFFF5B231(Code_Near_Call), 0xFFF5B27E(Code_Near_Call), 0xFFF5B2CB(Code_Near_Call), 0xFFF5C83A(Code_Near_Call), 0xFFF5C890(Code_Near_Call)
  FFF5B46D  5B11              movu.b  r1, r1
  FFF5B46F  75514E            cmp     #4Eh, r1 ; 'N'
  FFF5B472  11                beq.s   loc_FFF5B47B  ; XREF OUT: 0xFFF5B47B:loc_FFF5B47B
  FFF5B473  755145            cmp     #45h, r1 ; 'E'
  FFF5B476  15                beq.s   loc_FFF5B47B  ; XREF OUT: 0xFFF5B47B:loc_FFF5B47B
  FFF5B477  FB16FF            mov.l   #-1, r1
  FFF5B47A  02                rts
loc_FFF5B47B:
  ; XREF IN: 0xFFF5B472(Code_Near_Jump), 0xFFF5B476(Code_Near_Jump)
  FFF5B47B  6611              mov.l   #1, r1
  FFF5B47D  02                rts
