; ============================================================================
; Function: sub_FFF370FC
; Address:  0xFFF370FC - 0xFFF3711F (size=35 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF23A3C (sub_FFF23A32) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF36F7A (sub_FFF36F7A) [Code_Near_Call]
; ============================================================================

sub_FFF370FC:
  ; XREF IN: 0xFFF23A3C(Code_Near_Call)
  FFF370FC  FBF2AC070000      mov.l   #byte_7AC, r15  ; XREF OUT: 0x000007AC:byte_7AC
  FFF37102  58F4              movu.b  [r15], r4
  FFF37104  FB5205FEF7FF      mov.l   #unk_FFF7FE05, r5  ; XREF OUT: 0xFFF7FE05:unk_FFF7FE05
  FFF3710A  751430            mul     #30h, r4 ; '0'
  FFF3710D  FEC453            movu.b  [r4, r5], r3
  FFF37110  5B12              movu.b  r1, r2
  FFF37112  59F102            movu.b  2[r15], r1
  FFF37115  3965FE            bsr.w   sub_FFF36F7A  ; XREF OUT: 0xFFF36F7A:sub_FFF36F7A
  FFF37118  7551FF            cmp     #-1, r1
  FFF3711B  FCDB11            scne.l  r1
  FFF3711E  02                rts
