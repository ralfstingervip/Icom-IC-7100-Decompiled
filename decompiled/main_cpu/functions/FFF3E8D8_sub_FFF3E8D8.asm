; ============================================================================
; Function: sub_FFF3E8D8
; Address:  0xFFF3E8D8 - 0xFFF3E934 (size=92 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF21B3A (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF3E674 (sub_FFF3E674) [Code_Near_Call]
;   <- 0xFFF3EC77 (sub_FFF3EC46) [Code_Near_Call]
;   <- 0xFFF3EF15 (sub_FFF3EF15) [Code_Near_Call]
;   <- 0xFFF41C44 (sub_FFF4184B) [Code_Near_Call]
; Callees (10):
;   -> 0xFFF3E4C5 (sub_FFF3E4C5) [Code_Near_Call]
;   -> 0xFFF3C4FD (sub_FFF3C4FD) [Code_Near_Call]
;   -> 0xFFF3C50C (sub_FFF3C50C) [Code_Near_Call]
;   -> 0xFFF3C51B (sub_FFF3C51B) [Code_Near_Call]
;   -> 0xFFF3C566 (sub_FFF3C566) [Code_Near_Call]
;   -> 0xFFF3C582 (sub_FFF3C582) [Code_Near_Call]
;   -> 0xFFF3C5A8 (sub_FFF3C5A8) [Code_Near_Call]
;   -> 0xFFF3D9D0 (sub_FFF3D9D0) [Code_Near_Call]
;   -> 0xFFF06EED (sub_FFF06EED) [Code_Near_Call]
;   -> 0xFFF06F1B (sub_FFF06F1B) [Code_Near_Call]
; ============================================================================

sub_FFF3E8D8:
  ; XREF IN: 0xFFF21B3A(Code_Near_Call), 0xFFF3E674(Code_Near_Call), 0xFFF3EC77(Code_Near_Call), 0xFFF3EF15(Code_Near_Call), 0xFFF41C44(Code_Near_Call)
  FFF3E8D8  7EA6              push.l  r6
  FFF3E8DA  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3E8E0  6606              mov.l   #0, r6
  FFF3E8E2  F456              btst    #6, [r5].b
  FFF3E8E4  2018              beq.b   loc_FFF3E8FC  ; XREF OUT: 0xFFF3E8FC:loc_FFF3E8FC
  FFF3E8E6  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF3E8EC  F457              btst    #7, [r5].b
  FFF3E8EE  210C              bne.b   loc_FFF3E8FA  ; XREF OUT: 0xFFF3E8FA:loc_FFF3E8FA
  FFF3E8F0  F456              btst    #6, [r5].b
  FFF3E8F2  18                bne.s   loc_FFF3E8FA  ; XREF OUT: 0xFFF3E8FA:loc_FFF3E8FA
  FFF3E8F3  05D2FBFF          bsr.a   sub_FFF3E4C5  ; XREF OUT: 0xFFF3E4C5:sub_FFF3E4C5
  FFF3E8F7  6101              cmp     #0, r1
  FFF3E8F9  13                beq.s   loc_FFF3E8FC  ; XREF OUT: 0xFFF3E8FC:loc_FFF3E8FC
loc_FFF3E8FA:
  ; XREF IN: 0xFFF3E8EE(Code_Near_Jump), 0xFFF3E8F2(Code_Near_Jump)
  FFF3E8FA  6616              mov.l   #1, r6
loc_FFF3E8FC:
  ; XREF IN: 0xFFF3E8E4(Code_Near_Jump), 0xFFF3E8F9(Code_Near_Jump)
  FFF3E8FC  FB22ADD50000      mov.l   #byte_D5AD, r2  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF3E902  5823              movu.b  [r2], r3
  FFF3E904  4736              cmp     r3, r6
  FFF3E906  202B              beq.b   loc_FFF3E931  ; XREF OUT: 0xFFF3E931:loc_FFF3E931
  FFF3E908  6103              cmp     #0, r3
  FFF3E90A  FCD020            sceq.b  [r2]
  FFF3E90D  05F0DBFF          bsr.a   sub_FFF3C4FD  ; XREF OUT: 0xFFF3C4FD:sub_FFF3C4FD
  FFF3E911  05FBDBFF          bsr.a   sub_FFF3C50C  ; XREF OUT: 0xFFF3C50C:sub_FFF3C50C
  FFF3E915  0506DCFF          bsr.a   sub_FFF3C51B  ; XREF OUT: 0xFFF3C51B:sub_FFF3C51B
  FFF3E919  054DDCFF          bsr.a   sub_FFF3C566  ; XREF OUT: 0xFFF3C566:sub_FFF3C566
  FFF3E91D  0565DCFF          bsr.a   sub_FFF3C582  ; XREF OUT: 0xFFF3C582:sub_FFF3C582
  FFF3E921  0587DCFF          bsr.a   sub_FFF3C5A8  ; XREF OUT: 0xFFF3C5A8:sub_FFF3C5A8
  FFF3E925  05ABF0FF          bsr.a   sub_FFF3D9D0  ; XREF OUT: 0xFFF3D9D0:sub_FFF3D9D0
  FFF3E929  05C485FC          bsr.a   sub_FFF06EED  ; XREF OUT: 0xFFF06EED:sub_FFF06EED
  FFF3E92D  05EE85FC          bsr.a   sub_FFF06F1B  ; XREF OUT: 0xFFF06F1B:sub_FFF06F1B
loc_FFF3E931:
  ; XREF IN: 0xFFF3E906(Code_Near_Jump)
  FFF3E931  3F6601            rtsd    #4, r6-r6
