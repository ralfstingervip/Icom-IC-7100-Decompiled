; ============================================================================
; Function: sub_FFF56724
; Address:  0xFFF56724 - 0xFFF56755 (size=49 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF317DE (sub_FFF317DE) [Code_Near_Call]
; ============================================================================

sub_FFF56724:
  ; XREF IN: 0xFFF317DE(Code_Near_Call)
  FFF56724  FB1244090000      mov.l   #byte_944, r1  ; XREF OUT: 0x00000944:byte_944
  FFF5672A  FB2211430000      mov.l   #byte_4311, r2  ; XREF OUT: 0x00004311:byte_4311
  FFF56730  754320            mov.l   #20h, r3 ; ' '
  FFF56733  7F8F              smovf
  FFF56735  FB1204090000      mov.l   #byte_904, r1  ; XREF OUT: 0x00000904:byte_904
  FFF5673B  FB22D1420000      mov.l   #byte_42D1, r2  ; XREF OUT: 0x000042D1:byte_42D1
  FFF56741  754340            mov.l   #40h, r3 ; '@'
  FFF56744  7F8F              smovf
  FFF56746  FB3264090000      mov.l   #byte_964, r3  ; XREF OUT: 0x00000964:byte_964
  FFF5674C  FB42CD420000      mov.l   #byte_42CD, r4  ; XREF OUT: 0x000042CD:byte_42CD
  FFF56752  E043              mov.l   [r4], [r3]
  FFF56754  02                rts
