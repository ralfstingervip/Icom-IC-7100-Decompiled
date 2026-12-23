; ============================================================================
; Function: sub_FFF36371
; Address:  0xFFF36371 - 0xFFF363A5 (size=52 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF363CE (sub_FFF363A5) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF19693 (sub_FFF19693) [Code_Near_Jump]
; ============================================================================

sub_FFF36371:
  ; XREF IN: 0xFFF363CE(Code_Near_Call)
  FFF36371  FB52CCB10000      mov.l   #byte_B1CC, r5  ; XREF OUT: 0x0000B1CC:byte_B1CC
  FFF36377  5854              movu.b  [r5], r4
  FFF36379  FB5284070000      mov.l   #byte_784, r5  ; XREF OUT: 0x00000784:byte_784
  FFF3637F  A85D              mov.l   4[r5], r5
  FFF36381  FB1294070000      mov.l   #byte_794, r1  ; XREF OUT: 0x00000794:byte_794
  FFF36387  06A10D1501        xor     4[r1].l, r5
  FFF3638C  4414              cmp     [r1], r4
  FFF3638E  FCDB41            scne.l  r4
  FFF36391  FD70C5FFFB8F00    tst     #8FFBFFh, r5
  FFF36398  13                beq.s   loc_FFF3639B  ; XREF OUT: 0xFFF3639B:loc_FFF3639B
  FFF36399  6614              mov.l   #1, r4
loc_FFF3639B:
  ; XREF IN: 0xFFF36398(Code_Near_Jump)
  FFF3639B  6104              cmp     #0, r4
  FFF3639D  17                beq.s   loc_FFF363A4  ; XREF OUT: 0xFFF363A4:loc_FFF363A4
  FFF3639E  6651              mov.l   #5, r1
  FFF363A0  04F332FE          bra.a   sub_FFF19693  ; XREF OUT: 0xFFF19693:sub_FFF19693
loc_FFF363A4:
  ; XREF IN: 0xFFF3639D(Code_Near_Jump)
  FFF363A4  02                rts
