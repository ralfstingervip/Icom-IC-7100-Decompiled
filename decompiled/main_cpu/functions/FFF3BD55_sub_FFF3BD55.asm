; ============================================================================
; Function: sub_FFF3BD55
; Address:  0xFFF3BD55 - 0xFFF3BD76 (size=33 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF10987 (sub_FFF107BA) [Code_Near_Call]
; ============================================================================

sub_FFF3BD55:
  ; XREF IN: 0xFFF10987(Code_Near_Call)
  FFF3BD55  5F11              movu.w  r1, r1
  FFF3BD57  6605              mov.l   #0, r5
  FFF3BD59  755124            cmp     #24h, r1 ; '$'
  FFF3BD5C  2B09              ble.b   loc_FFF3BD65  ; XREF OUT: 0xFFF3BD65:loc_FFF3BD65
  FFF3BD5E  755129            cmp     #29h, r1 ; ')'
  FFF3BD61  2110              bne.b   loc_FFF3BD71  ; XREF OUT: 0xFFF3BD71:loc_FFF3BD71
  FFF3BD63  2E10              bra.b   loc_FFF3BD73  ; XREF OUT: 0xFFF3BD73:loc_FFF3BD73
loc_FFF3BD65:
  ; XREF IN: 0xFFF3BD5C(Code_Near_Jump)
  FFF3BD65  6131              cmp     #3, r1
  FFF3BD67  12                beq.s   loc_FFF3BD71  ; XREF OUT: 0xFFF3BD71:loc_FFF3BD71
  FFF3BD68  6151              cmp     #5, r1
  FFF3BD6A  17                beq.s   loc_FFF3BD71  ; XREF OUT: 0xFFF3BD71:loc_FFF3BD71
  FFF3BD6B  6161              cmp     #6, r1
  FFF3BD6D  14                beq.s   loc_FFF3BD71  ; XREF OUT: 0xFFF3BD71:loc_FFF3BD71
  FFF3BD6E  6171              cmp     #7, r1
  FFF3BD70  1B                bne.s   loc_FFF3BD73  ; XREF OUT: 0xFFF3BD73:loc_FFF3BD73
loc_FFF3BD71:
  ; XREF IN: 0xFFF3BD61(Code_Near_Jump), 0xFFF3BD67(Code_Near_Jump), 0xFFF3BD6A(Code_Near_Jump), 0xFFF3BD6D(Code_Near_Jump)
  FFF3BD71  6615              mov.l   #1, r5
loc_FFF3BD73:
  ; XREF IN: 0xFFF3BD63(Code_Near_Jump), 0xFFF3BD70(Code_Near_Jump)
  FFF3BD73  EF51              mov.l   r5, r1
  FFF3BD75  02                rts
