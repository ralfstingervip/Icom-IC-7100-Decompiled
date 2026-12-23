; ============================================================================
; Function: sub_FFF7B621
; Address:  0xFFF7B621 - 0xFFF7B657 (size=54 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0DD07 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0DD40 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0DDAF (sub_FFF0C94B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7C617 (sub_FFF7C617) [Code_Near_Call]
; ============================================================================

sub_FFF7B621:
  ; XREF IN: 0xFFF0DD07(Code_Near_Call), 0xFFF0DD40(Code_Near_Call), 0xFFF0DDAF(Code_Near_Call)
  FFF7B621  7EA6              push.l  r6
  FFF7B623  EF26              mov.l   r2, r6
  FFF7B625  5822              movu.b  [r2], r2
  FFF7B627  EF1F              mov.l   r1, r15
  FFF7B629  6102              cmp     #0, r2
  FFF7B62B  2029              beq.b   loc_FFF7B654  ; XREF OUT: 0xFFF7B654:loc_FFF7B654
  FFF7B62D  2E1B              bra.b   loc_FFF7B648  ; XREF OUT: 0xFFF7B648:loc_FFF7B648
loc_FFF7B62F:
  ; XREF IN: 0xFFF7B650(Code_Near_Jump)
  FFF7B62F  EF12              mov.l   r1, r2
  FFF7B631  EF63              mov.l   r6, r3
loc_FFF7B633:
  ; XREF IN: 0xFFF7B641(Code_Near_Jump)
  FFF7B633  6213              add     #1, r3
  FFF7B635  5835              movu.b  [r3], r5
  FFF7B637  6105              cmp     #0, r5
  FFF7B639  201B              beq.b   loc_FFF7B654  ; XREF OUT: 0xFFF7B654:loc_FFF7B654
  FFF7B63B  6212              add     #1, r2
  FFF7B63D  5824              movu.b  [r2], r4
  FFF7B63F  4434              cmp     [r3], r4
  FFF7B641  20F2              beq.b   loc_FFF7B633  ; XREF OUT: 0xFFF7B633:loc_FFF7B633
  FFF7B643  711F01            add     #1, r1, r15
  FFF7B646  5862              movu.b  [r6], r2
loc_FFF7B648:
  ; XREF IN: 0xFFF7B62D(Code_Near_Jump)
  FFF7B648  EFF1              mov.l   r15, r1
  FFF7B64A  05CD0F00          bsr.a   sub_FFF7C617  ; XREF OUT: 0xFFF7C617:sub_FFF7C617
  FFF7B64E  6101              cmp     #0, r1
  FFF7B650  21DF              bne.b   loc_FFF7B62F  ; XREF OUT: 0xFFF7B62F:loc_FFF7B62F
  FFF7B652  6601              mov.l   #0, r1
loc_FFF7B654:
  ; XREF IN: 0xFFF7B62B(Code_Near_Jump), 0xFFF7B639(Code_Near_Jump)
  FFF7B654  3F6601            rtsd    #4, r6-r6
