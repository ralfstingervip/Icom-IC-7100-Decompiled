; ============================================================================
; Function: sub_FFF44799
; Address:  0xFFF44799 - 0xFFF44847 (size=174 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF36D8F (sub_FFF36D8F) [Code_Near_Call]
;   <- 0xFFF43730 (sub_FFF43730) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF4475F (sub_FFF4475F) [Code_Near_Call]
;   -> 0xFFF45457 (sub_FFF45457) [Code_Near_Call]
;   -> 0xFFF45506 (sub_FFF45506) [Code_Near_Call]
; ============================================================================

sub_FFF44799:
  ; XREF IN: 0xFFF36D8F(Code_Near_Call), 0xFFF43730(Code_Near_Call)
  FFF44799  39C6FF            bsr.w   sub_FFF4475F  ; XREF OUT: 0xFFF4475F:sub_FFF4475F
  FFF4479C  6101              cmp     #0, r1
  FFF4479E  2178              bne.b   loc_FFF44816  ; XREF OUT: 0xFFF44816:loc_FFF44816
  FFF447A0  FB52E2E90000      mov.l   #byte_E9E2, r5  ; XREF OUT: 0x0000E9E2:byte_E9E2
  FFF447A6  F456              btst    #6, [r5].b
  FFF447A8  FCDB42            scgeu.l r4
  FFF447AB  714200            add     #0, r4, r2
  FFF447AE  2072              beq.b   loc_FFF44820  ; XREF OUT: 0xFFF44820:loc_FFF44820
  FFF447B0  F455              btst    #5, [r5].b
  FFF447B2  FCDB42            scgeu.l r4
  FFF447B5  FB32C0DB0000      mov.l   #byte_DBC0, r3  ; XREF OUT: 0x0000DBC0:byte_DBC0
  FFF447BB  C334              mov.b   r4, [r3]
  FFF447BD  F454              btst    #4, [r5].b
  FFF447BF  FCDB52            scgeu.l r5
  FFF447C2  FB42C1DB0000      mov.l   #byte_DBC1, r4  ; XREF OUT: 0x0000DBC1:byte_DBC1
  FFF447C8  C345              mov.b   r5, [r4]
  FFF447CA  FB32E3E90000      mov.l   #byte_E9E3, r3  ; XREF OUT: 0x0000E9E3:byte_E9E3
  FFF447D0  FB52C2DB0000      mov.l   #byte_DBC2, r5  ; XREF OUT: 0x0000DBC2:byte_DBC2
  FFF447D6  F430              btst    #0, [r3].b
  FFF447D8  FCFC52            bmgeu   #7, [r5].b
  FFF447DB  7C02              btst    #0, r2
  FFF447DD  FCF852            bmgeu   #6, [r5].b
  FFF447E0  05770C00          bsr.a   sub_FFF45457  ; XREF OUT: 0xFFF45457:sub_FFF45457
  FFF447E4  FB52C2DB0000      mov.l   #byte_DBC2, r5  ; XREF OUT: 0x0000DBC2:byte_DBC2
  FFF447EA  7C01              btst    #0, r1
  FFF447EC  FCF452            bmgeu   #5, [r5].b
  FFF447EF  FB12C3DB0000      mov.l   #byte_DBC3, r1  ; XREF OUT: 0x0000DBC3:byte_DBC3
  FFF447F5  FB22B6DB0000      mov.l   #byte_DBB6, r2  ; XREF OUT: 0x0000DBB6:byte_DBB6
  FFF447FB  6683              mov.l   #8, r3
  FFF447FD  7F8F              smovf
  FFF447FF  05070D00          bsr.a   sub_FFF45506  ; XREF OUT: 0xFFF45506:sub_FFF45506
  FFF44803  FB52CBDB0000      mov.l   #byte_DBCB, r5  ; XREF OUT: 0x0000DBCB:byte_DBCB
  FFF44809  FB42BFDB0000      mov.l   #byte_DBBF, r4  ; XREF OUT: 0x0000DBBF:byte_DBBF
  FFF4480F  C351              mov.b   r1, [r5]
  FFF44811  F84401            mov.b   #1, [r4]
  FFF44814  2E0C              bra.b   loc_FFF44820  ; XREF OUT: 0xFFF44820:loc_FFF44820
loc_FFF44816:
  ; XREF IN: 0xFFF4479E(Code_Near_Jump)
  FFF44816  FB42BFDB0000      mov.l   #byte_DBBF, r4  ; XREF OUT: 0x0000DBBF:byte_DBBF
  FFF4481C  F84401            mov.b   #1, [r4]
  FFF4481F  02                rts
loc_FFF44820:
  ; XREF IN: 0xFFF447AE(Code_Near_Jump), 0xFFF44814(Code_Near_Jump)
  FFF44820  FB42E3E90000      mov.l   #byte_E9E3, r4  ; XREF OUT: 0x0000E9E3:byte_E9E3
  FFF44826  FB52CCDB0000      mov.l   #byte_DBCC, r5  ; XREF OUT: 0x0000DBCC:byte_DBCC
  FFF4482C  F442              btst    #2, [r4].b
  FFF4482E  FCF852            bmgeu   #6, [r5].b
  FFF44831  F441              btst    #1, [r4].b
  FFF44833  FCFC52            bmgeu   #7, [r5].b
  FFF44836  FB52CA3F0000      mov.l   #byte_3FCA, r5  ; XREF OUT: 0x00003FCA:byte_3FCA
  FFF4483C  5C55              movu.w  [r5], r5
  FFF4483E  FB4270370000      mov.l   #byte_3770, r4  ; XREF OUT: 0x00003770:byte_3770
  FFF44844  D345              mov.w   r5, [r4]
  FFF44846  02                rts
