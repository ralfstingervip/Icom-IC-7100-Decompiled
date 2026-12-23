; ============================================================================
; Function: sub_FFF4E732
; Address:  0xFFF4E732 - 0xFFF4E753 (size=33 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF4E7AD (sub_FFF4E774) [Code_Near_Call]
;   <- 0xFFF4E7CB (sub_FFF4E774) [Code_Near_Call]
;   <- 0xFFF4E7DC (sub_FFF4E774) [Code_Near_Call]
;   <- 0xFFF4E7F6 (sub_FFF4E774) [Code_Near_Call]
;   <- 0xFFF4E842 (sub_FFF4E840) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Jump]
; ============================================================================

sub_FFF4E732:
  ; XREF IN: 0xFFF4E7AD(Code_Near_Call), 0xFFF4E7CB(Code_Near_Call), 0xFFF4E7DC(Code_Near_Call), 0xFFF4E7F6(Code_Near_Call), 0xFFF4E842(Code_Near_Call)
  FFF4E732  FB52E3E90000      mov.l   #byte_E9E3, r5  ; XREF OUT: 0x0000E9E3:byte_E9E3
  FFF4E738  5B11              movu.b  r1, r1
  FFF4E73A  F452              btst    #2, [r5].b
  FFF4E73C  FCDB42            scgeu.l r4
  FFF4E73F  6101              cmp     #0, r1
  FFF4E741  18                bne.s   loc_FFF4E749  ; XREF OUT: 0xFFF4E749:loc_FFF4E749
  FFF4E742  6104              cmp     #0, r4
  FFF4E744  200E              beq.b   loc_FFF4E752  ; XREF OUT: 0xFFF4E752:loc_FFF4E752
  FFF4E746  F05A              bclr    #2, [r5].b
  FFF4E748  0E                bra.s   loc_FFF4E74E  ; XREF OUT: 0xFFF4E74E:loc_FFF4E74E
loc_FFF4E749:
  ; XREF IN: 0xFFF4E741(Code_Near_Jump)
  FFF4E749  6104              cmp     #0, r4
  FFF4E74B  1F                bne.s   loc_FFF4E752  ; XREF OUT: 0xFFF4E752:loc_FFF4E752
  FFF4E74C  F052              bset    #2, [r5].b
loc_FFF4E74E:
  ; XREF IN: 0xFFF4E748(Code_Near_Jump)
  FFF4E74E  04BAF6FF          bra.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
loc_FFF4E752:
  ; XREF IN: 0xFFF4E744(Code_Near_Jump), 0xFFF4E74B(Code_Near_Jump)
  FFF4E752  02                rts
