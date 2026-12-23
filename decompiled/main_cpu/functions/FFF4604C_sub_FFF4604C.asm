; ============================================================================
; Function: sub_FFF4604C
; Address:  0xFFF4604C - 0xFFF460BA (size=110 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF43F2B (sub_FFF43F29) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF454E8 (sub_FFF454E8) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF9CCC1: '            '
;   0xFFF9CCCE: '        '
; ============================================================================

sub_FFF4604C:
  ; XREF IN: 0xFFF43F2B(Code_Near_Call)
  FFF4604C  6E67              pushm   r6-r7
  FFF4604E  FB52E2DB0000      mov.l   #byte_DBE2, r5  ; XREF OUT: 0x0000DBE2:byte_DBE2
  FFF46054  6606              mov.l   #0, r6
  FFF46056  F55329            btst    #3, 29h[r5].b
  FFF46059  215A              bne.b   loc_FFF460B3  ; XREF OUT: 0xFFF460B3:loc_FFF460B3
  FFF4605B  398DF4            bsr.w   sub_FFF454E8  ; XREF OUT: 0xFFF454E8:sub_FFF454E8
  FFF4605E  6101              cmp     #0, r1
  FFF46060  2153              bne.b   loc_FFF460B3  ; XREF OUT: 0xFFF460B3:loc_FFF460B3
  FFF46062  FB22C1CCF9FF      mov.l   #asc_FFF9CCC1, r2; "            "  ; XREF OUT: 0xFFF9CCC1:asc_FFF9CCC1
  FFF46068  FB12FDDB0000      mov.l   #byte_DBFD, r1  ; XREF OUT: 0x0000DBFD:byte_DBFD
  FFF4606E  66C3              mov.l   #0Ch, r3
  FFF46070  058B5503          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF46074  6101              cmp     #0, r1
  FFF46076  213F              bne.b   loc_FFF460B5  ; XREF OUT: 0xFFF460B5:loc_FFF460B5
  FFF46078  FB72CECCF9FF      mov.l   #asc_FFF9CCCE, r7; "        "  ; XREF OUT: 0xFFF9CCCE:asc_FFF9CCCE
  FFF4607E  EF72              mov.l   r7, r2
  FFF46080  FB12F5DB0000      mov.l   #byte_DBF5, r1  ; XREF OUT: 0x0000DBF5:byte_DBF5
  FFF46086  6683              mov.l   #8, r3
  FFF46088  05735503          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4608C  6101              cmp     #0, r1
  FFF4608E  2127              bne.b   loc_FFF460B5  ; XREF OUT: 0xFFF460B5:loc_FFF460B5
  FFF46090  EF72              mov.l   r7, r2
  FFF46092  FB12EDDB0000      mov.l   #byte_DBED, r1  ; XREF OUT: 0x0000DBED:byte_DBED
  FFF46098  6683              mov.l   #8, r3
  FFF4609A  05615503          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4609E  6101              cmp     #0, r1
  FFF460A0  2115              bne.b   loc_FFF460B5  ; XREF OUT: 0xFFF460B5:loc_FFF460B5
  FFF460A2  EF72              mov.l   r7, r2
  FFF460A4  FB12E5DB0000      mov.l   #byte_DBE5, r1  ; XREF OUT: 0x0000DBE5:byte_DBE5
  FFF460AA  6683              mov.l   #8, r3
  FFF460AC  054F5503          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF460B0  6101              cmp     #0, r1
  FFF460B2  1B                bne.s   loc_FFF460B5  ; XREF OUT: 0xFFF460B5:loc_FFF460B5
loc_FFF460B3:
  ; XREF IN: 0xFFF46059(Code_Near_Jump), 0xFFF46060(Code_Near_Jump)
  FFF460B3  6616              mov.l   #1, r6
loc_FFF460B5:
  ; XREF IN: 0xFFF46076(Code_Near_Jump), 0xFFF4608E(Code_Near_Jump), 0xFFF460A0(Code_Near_Jump), 0xFFF460B2(Code_Near_Jump)
  FFF460B5  EF61              mov.l   r6, r1
  FFF460B7  3F6702            rtsd    #8, r6-r7
