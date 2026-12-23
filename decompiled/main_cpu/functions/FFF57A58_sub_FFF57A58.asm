; ============================================================================
; Function: sub_FFF57A58
; Address:  0xFFF57A58 - 0xFFF57A78 (size=32 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4D316 (sub_FFF4D2B3) [Code_Near_Call]
;   <- 0xFFF57A3D (sub_FFF57A31) [Code_Near_Call]
; ============================================================================

sub_FFF57A58:
  ; XREF IN: 0xFFF4D316(Code_Near_Call), 0xFFF57A3D(Code_Near_Call)
  FFF57A58  5B11              movu.b  r1, r1
  FFF57A5A  5B22              movu.b  r2, r2
  FFF57A5C  6605              mov.l   #0, r5
  FFF57A5E  4721              cmp     r2, r1
  FFF57A60  2013              beq.b   loc_FFF57A73  ; XREF OUT: 0xFFF57A73:loc_FFF57A73
  FFF57A62  755141            cmp     #41h, r1 ; 'A'
  FFF57A65  16                beq.s   loc_FFF57A6B  ; XREF OUT: 0xFFF57A6B:loc_FFF57A6B
  FFF57A66  755120            cmp     #20h, r1 ; ' '
  FFF57A69  210C              bne.b   loc_FFF57A75  ; XREF OUT: 0xFFF57A75:loc_FFF57A75
loc_FFF57A6B:
  ; XREF IN: 0xFFF57A65(Code_Near_Jump)
  FFF57A6B  755241            cmp     #41h, r2 ; 'A'
  FFF57A6E  15                beq.s   loc_FFF57A73  ; XREF OUT: 0xFFF57A73:loc_FFF57A73
  FFF57A6F  755220            cmp     #20h, r2 ; ' '
  FFF57A72  1B                bne.s   loc_FFF57A75  ; XREF OUT: 0xFFF57A75:loc_FFF57A75
loc_FFF57A73:
  ; XREF IN: 0xFFF57A60(Code_Near_Jump), 0xFFF57A6E(Code_Near_Jump)
  FFF57A73  6615              mov.l   #1, r5
loc_FFF57A75:
  ; XREF IN: 0xFFF57A69(Code_Near_Jump), 0xFFF57A72(Code_Near_Jump)
  FFF57A75  EF51              mov.l   r5, r1
  FFF57A77  02                rts
