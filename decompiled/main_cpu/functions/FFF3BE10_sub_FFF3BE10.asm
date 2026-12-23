; ============================================================================
; Function: sub_FFF3BE10
; Address:  0xFFF3BE10 - 0xFFF3BE25 (size=21 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3C03B (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF3BE10:
  ; XREF IN: 0xFFF3C03B(Code_Near_Call)
  FFF3BE10  5F11              movu.w  r1, r1
  FFF3BE12  6605              mov.l   #0, r5
  FFF3BE14  75518D            cmp     #-73h, r1
  FFF3BE17  11                beq.s   loc_FFF3BE20  ; XREF OUT: 0xFFF3BE20:loc_FFF3BE20
  FFF3BE18  755189            cmp     #-77h, r1
  FFF3BE1B  15                beq.s   loc_FFF3BE20  ; XREF OUT: 0xFFF3BE20:loc_FFF3BE20
  FFF3BE1C  75519A            cmp     #-66h, r1
  FFF3BE1F  1B                bne.s   loc_FFF3BE22  ; XREF OUT: 0xFFF3BE22:loc_FFF3BE22
loc_FFF3BE20:
  ; XREF IN: 0xFFF3BE17(Code_Near_Jump), 0xFFF3BE1B(Code_Near_Jump)
  FFF3BE20  6615              mov.l   #1, r5
loc_FFF3BE22:
  ; XREF IN: 0xFFF3BE1F(Code_Near_Jump)
  FFF3BE22  EF51              mov.l   r5, r1
  FFF3BE24  02                rts
