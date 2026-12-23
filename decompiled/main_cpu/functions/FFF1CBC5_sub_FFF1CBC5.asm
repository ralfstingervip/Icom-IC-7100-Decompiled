; ============================================================================
; Function: sub_FFF1CBC5
; Address:  0xFFF1CBC5 - 0xFFF1CBF9 (size=52 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF24B44 (isr_vec_218) [Code_Near_Call]
; ============================================================================

sub_FFF1CBC5:
  ; XREF IN: 0xFFF24B44(Code_Near_Call)
  FFF1CBC5  6605              mov.l   #0, r5
  FFF1CBC7  FB42C2B50000      mov.l   #byte_B5C2, r4  ; XREF OUT: 0x0000B5C2:byte_B5C2
  FFF1CBCD  C345              mov.b   r5, [r4]
  FFF1CBCF  804D              mov.b   r5, 1[r4]
  FFF1CBD1  FB52BFB50000      mov.l   #byte_B5BF, r5  ; XREF OUT: 0x0000B5BF:byte_B5BF
  FFF1CBD7  6604              mov.l   #0, r4
  FFF1CBD9  C354              mov.b   r4, [r5]
  FFF1CBDB  805C              mov.b   r4, 1[r5]
  FFF1CBDD  FB32EAB10000      mov.l   #byte_B1EA, r3  ; XREF OUT: 0x0000B1EA:byte_B1EA
  FFF1CBE3  FB52E7B10000      mov.l   #byte_B1E7, r5  ; XREF OUT: 0x0000B1E7:byte_B1E7
  FFF1CBE9  D334              mov.w   r4, [r3]
  FFF1CBEB  D354              mov.w   r4, [r5]
  FFF1CBED  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF1CBF3  FA44AD0301        mov.b   #1, 3ADh[r4]
  FFF1CBF8  02                rts
