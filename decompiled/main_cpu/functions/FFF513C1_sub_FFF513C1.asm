; ============================================================================
; Function: sub_FFF513C1
; Address:  0xFFF513C1 - 0xFFF51462 (size=161 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3C027 (sub_FFF3BF6F) [Code_Near_Call]
;   <- 0xFFF3C031 (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF513C1:
  ; XREF IN: 0xFFF3C027(Code_Near_Call), 0xFFF3C031(Code_Near_Call)
  FFF513C1  5F11              movu.w  r1, r1
  FFF513C3  755187            cmp     #-79h, r1
  FFF513C6  200E              beq.b   loc_FFF513D4  ; XREF OUT: 0xFFF513D4:loc_FFF513D4
  FFF513C8  755198            cmp     #-68h, r1
  FFF513CB  11                beq.s   loc_FFF513D4  ; XREF OUT: 0xFFF513D4:loc_FFF513D4
  FFF513CC  75519D            cmp     #-63h, r1
  FFF513CF  15                beq.s   loc_FFF513D4  ; XREF OUT: 0xFFF513D4:loc_FFF513D4
  FFF513D0  7551A6            cmp     #-5Ah, r1
  FFF513D3  1E                bne.s   loc_FFF513D9  ; XREF OUT: 0xFFF513D9:loc_FFF513D9
loc_FFF513D4:
  ; XREF IN: 0xFFF513C6(Code_Near_Jump), 0xFFF513CB(Code_Near_Jump), 0xFFF513CF(Code_Near_Jump)
  FFF513D4  6611              mov.l   #1, r1
  FFF513D6  388B00            bra.w   loc_FFF51461  ; XREF OUT: 0xFFF51461:loc_FFF51461
loc_FFF513D9:
  ; XREF IN: 0xFFF513D3(Code_Near_Jump)
  FFF513D9  75518E            cmp     #-72h, r1
  FFF513DC  1E                bne.s   loc_FFF513E2  ; XREF OUT: 0xFFF513E2:loc_FFF513E2
  FFF513DD  6621              mov.l   #2, r1
  FFF513DF  388200            bra.w   loc_FFF51461  ; XREF OUT: 0xFFF51461:loc_FFF51461
loc_FFF513E2:
  ; XREF IN: 0xFFF513DC(Code_Near_Jump)
  FFF513E2  755191            cmp     #-6Fh, r1
  FFF513E5  204A              beq.b   loc_FFF5142F  ; XREF OUT: 0xFFF5142F:loc_FFF5142F
  FFF513E7  755192            cmp     #-6Eh, r1
  FFF513EA  2045              beq.b   loc_FFF5142F  ; XREF OUT: 0xFFF5142F:loc_FFF5142F
  FFF513EC  755193            cmp     #-6Dh, r1
  FFF513EF  2040              beq.b   loc_FFF5142F  ; XREF OUT: 0xFFF5142F:loc_FFF5142F
  FFF513F1  755194            cmp     #-6Ch, r1
  FFF513F4  203B              beq.b   loc_FFF5142F  ; XREF OUT: 0xFFF5142F:loc_FFF5142F
  FFF513F6  755195            cmp     #-6Bh, r1
  FFF513F9  203A              beq.b   loc_FFF51433  ; XREF OUT: 0xFFF51433:loc_FFF51433
  FFF513FB  7551A4            cmp     #-5Ch, r1
  FFF513FE  2039              beq.b   loc_FFF51437  ; XREF OUT: 0xFFF51437:loc_FFF51437
  FFF51400  7551A9            cmp     #-57h, r1
  FFF51403  2038              beq.b   loc_FFF5143B  ; XREF OUT: 0xFFF5143B:loc_FFF5143B
  FFF51405  7551AE            cmp     #-52h, r1
  FFF51408  2037              beq.b   loc_FFF5143F  ; XREF OUT: 0xFFF5143F:loc_FFF5143F
  FFF5140A  7551AF            cmp     #-51h, r1
  FFF5140D  2036              beq.b   loc_FFF51443  ; XREF OUT: 0xFFF51443:loc_FFF51443
  FFF5140F  7551B0            cmp     #-50h, r1
  FFF51412  2035              beq.b   loc_FFF51447  ; XREF OUT: 0xFFF51447:loc_FFF51447
  FFF51414  7551B1            cmp     #-4Fh, r1
  FFF51417  2034              beq.b   loc_FFF5144B  ; XREF OUT: 0xFFF5144B:loc_FFF5144B
  FFF51419  7551B2            cmp     #-4Eh, r1
  FFF5141C  2033              beq.b   loc_FFF5144F  ; XREF OUT: 0xFFF5144F:loc_FFF5144F
  FFF5141E  7551B3            cmp     #-4Dh, r1
  FFF51421  2032              beq.b   loc_FFF51453  ; XREF OUT: 0xFFF51453:loc_FFF51453
  FFF51423  7551B4            cmp     #-4Ch, r1
  FFF51426  2031              beq.b   loc_FFF51457  ; XREF OUT: 0xFFF51457:loc_FFF51457
  FFF51428  7551B5            cmp     #-4Bh, r1
  FFF5142B  2030              beq.b   loc_FFF5145B  ; XREF OUT: 0xFFF5145B:loc_FFF5145B
  FFF5142D  2E32              bra.b   loc_FFF5145F  ; XREF OUT: 0xFFF5145F:loc_FFF5145F
loc_FFF5142F:
  ; XREF IN: 0xFFF513E5(Code_Near_Jump), 0xFFF513EA(Code_Near_Jump), 0xFFF513EF(Code_Near_Jump), 0xFFF513F4(Code_Near_Jump)
  FFF5142F  6641              mov.l   #4, r1
  FFF51431  2E30              bra.b   loc_FFF51461  ; XREF OUT: 0xFFF51461:loc_FFF51461
loc_FFF51433:
  ; XREF IN: 0xFFF513F9(Code_Near_Jump)
  FFF51433  6651              mov.l   #5, r1
  FFF51435  2E2C              bra.b   loc_FFF51461  ; XREF OUT: 0xFFF51461:loc_FFF51461
loc_FFF51437:
  ; XREF IN: 0xFFF513FE(Code_Near_Jump)
  FFF51437  6631              mov.l   #3, r1
  FFF51439  2E28              bra.b   loc_FFF51461  ; XREF OUT: 0xFFF51461:loc_FFF51461
loc_FFF5143B:
  ; XREF IN: 0xFFF51403(Code_Near_Jump)
  FFF5143B  6661              mov.l   #6, r1
  FFF5143D  2E24              bra.b   loc_FFF51461  ; XREF OUT: 0xFFF51461:loc_FFF51461
loc_FFF5143F:
  ; XREF IN: 0xFFF51408(Code_Near_Jump)
  FFF5143F  6671              mov.l   #7, r1
  FFF51441  2E20              bra.b   loc_FFF51461  ; XREF OUT: 0xFFF51461:loc_FFF51461
loc_FFF51443:
  ; XREF IN: 0xFFF5140D(Code_Near_Jump)
  FFF51443  6681              mov.l   #8, r1
  FFF51445  2E1C              bra.b   loc_FFF51461  ; XREF OUT: 0xFFF51461:loc_FFF51461
loc_FFF51447:
  ; XREF IN: 0xFFF51412(Code_Near_Jump)
  FFF51447  6691              mov.l   #9, r1
  FFF51449  2E18              bra.b   loc_FFF51461  ; XREF OUT: 0xFFF51461:loc_FFF51461
loc_FFF5144B:
  ; XREF IN: 0xFFF51417(Code_Near_Jump)
  FFF5144B  66A1              mov.l   #0Ah, r1
  FFF5144D  2E14              bra.b   loc_FFF51461  ; XREF OUT: 0xFFF51461:loc_FFF51461
loc_FFF5144F:
  ; XREF IN: 0xFFF5141C(Code_Near_Jump)
  FFF5144F  66D1              mov.l   #0Dh, r1
  FFF51451  2E10              bra.b   loc_FFF51461  ; XREF OUT: 0xFFF51461:loc_FFF51461
loc_FFF51453:
  ; XREF IN: 0xFFF51421(Code_Near_Jump)
  FFF51453  66F1              mov.l   #0Fh, r1
  FFF51455  2E0C              bra.b   loc_FFF51461  ; XREF OUT: 0xFFF51461:loc_FFF51461
loc_FFF51457:
  ; XREF IN: 0xFFF51426(Code_Near_Jump)
  FFF51457  754111            mov.l   #11h, r1
  FFF5145A  0F                bra.s   loc_FFF51461  ; XREF OUT: 0xFFF51461:loc_FFF51461
loc_FFF5145B:
  ; XREF IN: 0xFFF5142B(Code_Near_Jump)
  FFF5145B  754112            mov.l   #12h, r1
  FFF5145E  0B                bra.s   loc_FFF51461  ; XREF OUT: 0xFFF51461:loc_FFF51461
loc_FFF5145F:
  ; XREF IN: 0xFFF5142D(Code_Near_Jump)
  FFF5145F  6601              mov.l   #0, r1
loc_FFF51461:
  ; XREF IN: 0xFFF513D6(Code_Near_Jump), 0xFFF513DF(Code_Near_Jump), 0xFFF51431(Code_Near_Jump), 0xFFF51435(Code_Near_Jump), 0xFFF51439(Code_Near_Jump), 0xFFF5143D(Code_Near_Jump), 0xFFF51441(Code_Near_Jump), 0xFFF51445(Code_Near_Jump), ... (+6)
  FFF51461  02                rts
