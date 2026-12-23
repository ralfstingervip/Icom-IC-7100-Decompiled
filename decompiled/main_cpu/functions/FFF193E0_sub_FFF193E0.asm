; ============================================================================
; Function: sub_FFF193E0
; Address:  0xFFF193E0 - 0xFFF1948C (size=172 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF1BE4B (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF1CE48 (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF28DFB (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F78 (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF290DD (sub_FFF28FBC) [Code_Near_Call]
;   <- 0xFFF3650D (sub_FFF364CE) [Code_Near_Jump]
; Callees (3):
;   -> 0xFFF1AB13 (sub_FFF1AB13) [Code_Near_Call]
;   -> 0xFFF04A01 (sub_FFF04A01) [Code_Near_Call]
;   -> 0xFFF365A3 (sub_FFF365A3) [Code_Near_Jump]
; ============================================================================

sub_FFF193E0:
  ; XREF IN: 0xFFF1BE4B(Code_Near_Call), 0xFFF1CE48(Code_Near_Call), 0xFFF28DFB(Code_Near_Call), 0xFFF28F78(Code_Near_Call), 0xFFF290DD(Code_Near_Call), 0xFFF3650D(Code_Near_Jump)
  FFF193E0  FB52E8D50000      mov.l   #byte_D5E8, r5  ; XREF OUT: 0x0000D5E8:byte_D5E8
  FFF193E6  5853              movu.b  [r5], r3
  FFF193E8  755316            cmp     #16h, r3
  FFF193EB  2A22              bgt.b   loc_FFF1940D  ; XREF OUT: 0xFFF1940D:loc_FFF1940D
  FFF193ED  FB52CAB10000      mov.l   #byte_B1CA, r5  ; XREF OUT: 0x0000B1CA:byte_B1CA
  FFF193F3  F456              btst    #6, [r5].b
  FFF193F5  FCDB42            scgeu.l r4
  FFF193F8  F455              btst    #5, [r5].b
  FFF193FA  FCDB52            scgeu.l r5
  FFF193FD  5754              or      r5, r4
  FFF193FF  216F              bne.b   loc_FFF1946E  ; XREF OUT: 0xFFF1946E:loc_FFF1946E
  FFF19401  FB423B890000      mov.l   #byte_893B, r4  ; XREF OUT: 0x0000893B:byte_893B
  FFF19407  5845              movu.b  [r4], r5
  FFF19409  6105              cmp     #0, r5
  FFF1940B  2163              bne.b   loc_FFF1946E  ; XREF OUT: 0xFFF1946E:loc_FFF1946E
loc_FFF1940D:
  ; XREF IN: 0xFFF193EB(Code_Near_Jump)
  FFF1940D  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF19413  5845              movu.b  [r4], r5
  FFF19415  6115              cmp     #1, r5
  FFF19417  210F              bne.b   loc_FFF19426  ; XREF OUT: 0xFFF19426:loc_FFF19426
  FFF19419  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF1941F  B8C5              movu.w  4[r4], r5
  FFF19421  75554B            cmp     #4Bh, r5 ; 'K'
  FFF19424  214D              bne.b   loc_FFF19471  ; XREF OUT: 0xFFF19471:loc_FFF19471
loc_FFF19426:
  ; XREF IN: 0xFFF19417(Code_Near_Jump)
  FFF19426  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF1942C  F456              btst    #6, [r5].b
  FFF1942E  2140              bne.b   loc_FFF1946E  ; XREF OUT: 0xFFF1946E:loc_FFF1946E
  FFF19430  FB42D073F8FF      mov.l   #unk_FFF873D0, r4  ; XREF OUT: 0xFFF873D0:unk_FFF873D0
  FFF19436  6C43              shll    #4, r3
  FFF19438  6605              mov.l   #0, r5
  FFF1943A  4B34              add     r3, r4
  FFF1943C  7EA5              push.l  r5
  FFF1943E  7EA5              push.l  r5
  FFF19440  B3CD              movu.b  0Fh[r4], r5
  FFF19442  FB324C2D0000      mov.l   #byte_2D4C, r3  ; XREF OUT: 0x00002D4C:byte_2D4C
  FFF19448  6365              mul     #6, r5
  FFF1944A  4B53              add     r5, r3
  FFF1944C  B3C5              movu.b  0Eh[r4], r5
  FFF1944E  FB423CAA0000      mov.l   #byte_AA3C, r4  ; XREF OUT: 0x0000AA3C:byte_AA3C
  FFF19454  FB222E2D0000      mov.l   #byte_2D2E, r2  ; XREF OUT: 0x00002D2E:byte_2D2E
  FFF1945A  6365              mul     #6, r5
  FFF1945C  5841              movu.b  [r4], r1
  FFF1945E  4B52              add     r5, r2
  FFF19460  6634              mov.l   #3, r4
  FFF19462  05B11600          bsr.a   sub_FFF1AB13  ; XREF OUT: 0xFFF1AB13:sub_FFF1AB13
  FFF19466  6280              add     #8, sp
  FFF19468  FD7851FF00        min     #0FFh, r1
  FFF1946D  08                bra.s   loc_FFF19475  ; XREF OUT: 0xFFF19475:loc_FFF19475
loc_FFF1946E:
  ; XREF IN: 0xFFF193FF(Code_Near_Jump), 0xFFF1940B(Code_Near_Jump), 0xFFF1942E(Code_Near_Jump)
  FFF1946E  6602              mov.l   #0, r2
  FFF19470  0F                bra.s   loc_FFF19477  ; XREF OUT: 0xFFF19477:loc_FFF19477
loc_FFF19471:
  ; XREF IN: 0xFFF19424(Code_Near_Jump)
  FFF19471  0590B5FE          bsr.a   sub_FFF04A01  ; XREF OUT: 0xFFF04A01:sub_FFF04A01
loc_FFF19475:
  ; XREF IN: 0xFFF1946D(Code_Near_Jump)
  FFF19475  EF12              mov.l   r1, r2
loc_FFF19477:
  ; XREF IN: 0xFFF19470(Code_Near_Jump)
  FFF19477  5F22              movu.w  r2, r2
  FFF19479  FB3250340000      mov.l   #byte_3450, r3  ; XREF OUT: 0x00003450:byte_3450
  FFF1947F  453209            cmp     9[r3], r2
  FFF19482  11                beq.s   loc_FFF1948B  ; XREF OUT: 0xFFF1948B:loc_FFF1948B
  FFF19483  6691              mov.l   #9, r1
  FFF19485  5B22              movu.b  r2, r2
  FFF19487  041CD101          bra.a   sub_FFF365A3  ; XREF OUT: 0xFFF365A3:sub_FFF365A3
loc_FFF1948B:
  ; XREF IN: 0xFFF19482(Code_Near_Jump)
  FFF1948B  02                rts
