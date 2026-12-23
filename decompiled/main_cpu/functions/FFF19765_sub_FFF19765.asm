; ============================================================================
; Function: sub_FFF19765
; Address:  0xFFF19765 - 0xFFF1979A (size=53 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF1CE36 (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF28DA9 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F26 (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF2908B (sub_FFF28FBC) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF12671 (sub_FFF12671) [Code_Near_Call]
;   -> 0xFFF12680 (sub_FFF12680) [Code_Near_Call]
; ============================================================================

sub_FFF19765:
  ; XREF IN: 0xFFF1CE36(Code_Near_Call), 0xFFF28DA9(Code_Near_Call), 0xFFF28F26(Code_Near_Call), 0xFFF2908B(Code_Near_Call)
  FFF19765  7EA6              push.l  r6
  FFF19767  050A8FFF          bsr.a   sub_FFF12671  ; XREF OUT: 0xFFF12671:sub_FFF12671
  FFF1976B  6606              mov.l   #0, r6
  FFF1976D  6101              cmp     #0, r1
  FFF1976F  1A                bne.s   loc_FFF19779  ; XREF OUT: 0xFFF19779:loc_FFF19779
  FFF19770  05108FFF          bsr.a   sub_FFF12680  ; XREF OUT: 0xFFF12680:sub_FFF12680
  FFF19774  6111              cmp     #1, r1
  FFF19776  1B                bne.s   loc_FFF19779  ; XREF OUT: 0xFFF19779:loc_FFF19779
  FFF19777  6616              mov.l   #1, r6
loc_FFF19779:
  ; XREF IN: 0xFFF1976F(Code_Near_Jump), 0xFFF19776(Code_Near_Jump)
  FFF19779  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF1977F  F54102            btst    #1, 2[r4].b
  FFF19782  FCDB52            scgeu.l r5
  FFF19785  4756              cmp     r5, r6
  FFF19787  2010              beq.b   loc_FFF19797  ; XREF OUT: 0xFFF19797:loc_FFF19797
  FFF19789  FB5280B90000      mov.l   #byte_B980, r5  ; XREF OUT: 0x0000B980:byte_B980
  FFF1978F  F054              bset    #4, [r5].b
  FFF19791  7C06              btst    #0, r6
  FFF19793  FCE54202          bmgeu   #1, 2[r4].b
loc_FFF19797:
  ; XREF IN: 0xFFF19787(Code_Near_Jump)
  FFF19797  3F6601            rtsd    #4, r6-r6
