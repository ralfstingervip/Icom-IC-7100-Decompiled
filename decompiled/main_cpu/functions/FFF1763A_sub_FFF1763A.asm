; ============================================================================
; Function: sub_FFF1763A
; Address:  0xFFF1763A - 0xFFF1769D (size=99 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF1BCE6 (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF1CDDA (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF29001 (sub_FFF28FBC) [Code_Near_Call]
;   <- 0xFFF4273F (sub_FFF42629) [Code_Near_Call]
;   <- 0xFFF42749 (sub_FFF42747) [Code_Near_Call]
; ============================================================================

sub_FFF1763A:
  ; XREF IN: 0xFFF1BCE6(Code_Near_Call), 0xFFF1CDDA(Code_Near_Call), 0xFFF29001(Code_Near_Call), 0xFFF4273F(Code_Near_Call), 0xFFF42749(Code_Near_Call)
  FFF1763A  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF17640  7C01              btst    #0, r1
  FFF17642  FCF052            bmgeu   #4, [r5].b
  FFF17645  FB52A9D50000      mov.l   #byte_D5A9, r5  ; XREF OUT: 0x0000D5A9:byte_D5A9
  FFF1764B  7C01              btst    #0, r1
  FFF1764D  FCF452            bmgeu   #5, [r5].b
  FFF17650  F05C              bclr    #4, [r5].b
  FFF17652  FB52AAD50000      mov.l   #byte_D5AA, r5  ; XREF OUT: 0x0000D5AA:byte_D5AA
  FFF17658  7C01              btst    #0, r1
  FFF1765A  FCEC52            bmgeu   #3, [r5].b
  FFF1765D  7C01              btst    #0, r1
  FFF1765F  FCE852            bmgeu   #2, [r5].b
  FFF17662  F059              bclr    #1, [r5].b
  FFF17664  FB12A4A80000      mov.l   #byte_A8A4, r1  ; XREF OUT: 0x0000A8A4:byte_A8A4
  FFF1766A  66C3              mov.l   #0Ch, r3
  FFF1766C  6602              mov.l   #0, r2
  FFF1766E  7F88              sstr.b
  FFF17670  6605              mov.l   #0, r5
  FFF17672  FB42B0A80000      mov.l   #byte_A8B0, r4  ; XREF OUT: 0x0000A8B0:byte_A8B0
  FFF17678  C345              mov.b   r5, [r4]
  FFF1767A  FB42B1A80000      mov.l   #byte_A8B1, r4  ; XREF OUT: 0x0000A8B1:byte_A8B1
  FFF17680  C345              mov.b   r5, [r4]
  FFF17682  FB42B2A80000      mov.l   #byte_A8B2, r4  ; XREF OUT: 0x0000A8B2:byte_A8B2
  FFF17688  C345              mov.b   r5, [r4]
  FFF1768A  FB52FCD90000      mov.l   #byte_D9FC, r5  ; XREF OUT: 0x0000D9FC:byte_D9FC
  FFF17690  FB42B3A80000      mov.l   #byte_A8B3, r4  ; XREF OUT: 0x0000A8B3:byte_A8B3
  FFF17696  3C5300            mov.b   #0, 3[r5]
  FFF17699  F84400            mov.b   #0, [r4]
  FFF1769C  02                rts
