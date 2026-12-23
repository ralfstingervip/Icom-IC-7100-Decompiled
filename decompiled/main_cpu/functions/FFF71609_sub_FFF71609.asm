; ============================================================================
; Function: sub_FFF71609
; Address:  0xFFF71609 - 0xFFF7167D (size=116 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF71473 (sub_FFF71441) [Code_Near_Call]
;   <- 0xFFF71588 (sub_FFF71556) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF70636 (sub_FFF70636) [Code_Near_Call]
;   -> 0xFFF715D5 (sub_FFF715D5) [Code_Near_Call]
;   -> 0xFFF70245 (sub_FFF70245) [Code_Near_Call]
; ============================================================================

sub_FFF71609:
  ; XREF IN: 0xFFF71473(Code_Near_Call), 0xFFF71588(Code_Near_Call)
  FFF71609  7EA6              push.l  r6
  FFF7160B  6040              sub     #4, sp
  FFF7160D  F80400            mov.b   #0, 4+var_4[sp]
  FFF71610  66A6              mov.l   #0Ah, r6
loc_FFF71612:
  ; XREF IN: 0xFFF7163A(Code_Near_Jump)
  FFF71612  EF02              mov.l   sp, r2
  FFF71614  6611              mov.l   #1, r1
  FFF71616  0520F0FF          bsr.a   sub_FFF70636  ; XREF OUT: 0xFFF70636:sub_FFF70636
  FFF7161A  5805              movu.b  4+var_4[sp], r5
  FFF7161C  75251F            and     #1Fh, r5
  FFF7161F  C305              mov.b   r5, 4+var_4[sp]
  FFF71621  6155              cmp     #5, r5
  FFF71623  2019              beq.b   loc_FFF7163C  ; XREF OUT: 0xFFF7163C:loc_FFF7163C
  FFF71625  61B5              cmp     #0Bh, r5
  FFF71627  2046              beq.b   loc_FFF7166D  ; XREF OUT: 0xFFF7166D:loc_FFF7166D
  FFF71629  61D5              cmp     #0Dh, r5
  FFF7162B  19                bne.s   loc_FFF71634  ; XREF OUT: 0xFFF71634:loc_FFF71634
  FFF7162C  FB1200F944C0      mov.l   #-3FBB0700h, r1
  FFF71632  2E31              bra.b   loc_FFF71663  ; XREF OUT: 0xFFF71663:loc_FFF71663
loc_FFF71634:
  ; XREF IN: 0xFFF7162B(Code_Near_Jump)
  FFF71634  6016              sub     #1, r6
  FFF71636  5F66              movu.w  r6, r6
  FFF71638  6106              cmp     #0, r6
  FFF7163A  2AD8              bgt.b   loc_FFF71612  ; XREF OUT: 0xFFF71612:loc_FFF71612
loc_FFF7163C:
  ; XREF IN: 0xFFF71623(Code_Near_Jump)
  FFF7163C  FB1200FF44C0      mov.l   #-3FBB0100h, r1
  FFF71642  6106              cmp     #0, r6
  FFF71644  201F              beq.b   loc_FFF71663  ; XREF OUT: 0xFFF71663:loc_FFF71663
  FFF71646  398FFF            bsr.w   sub_FFF715D5  ; XREF OUT: 0xFFF715D5:sub_FFF715D5
  FFF71649  EF16              mov.l   r1, r6
  FFF7164B  6101              cmp     #0, r1
  FFF7164D  2811              bge.b   loc_FFF7165E  ; XREF OUT: 0xFFF7165E:loc_FFF7165E
  FFF7164F  FB12001345C0      mov.l   #-3FBAED00h, r1
  FFF71655  05F0EBFF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF71659  EF61              mov.l   r6, r1
  FFF7165B  3F6602            rtsd    #8, r6-r6
loc_FFF7165E:
  ; XREF IN: 0xFFF7164D(Code_Near_Jump)
  FFF7165E  6601              mov.l   #0, r1
  FFF71660  3F6602            rtsd    #8, r6-r6
loc_FFF71663:
  ; XREF IN: 0xFFF71632(Code_Near_Jump), 0xFFF71644(Code_Near_Jump)
  FFF71663  05E2EBFF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF71667  FB16FE            mov.l   #-2, r1
  FFF7166A  3F6602            rtsd    #8, r6-r6
loc_FFF7166D:
  ; XREF IN: 0xFFF71627(Code_Near_Jump)
  FFF7166D  FB1200F444C0      mov.l   #-3FBB0C00h, r1
  FFF71673  05D2EBFF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF71677  FB16FD            mov.l   #-3, r1
  FFF7167A  3F6602            rtsd    #8, r6-r6
