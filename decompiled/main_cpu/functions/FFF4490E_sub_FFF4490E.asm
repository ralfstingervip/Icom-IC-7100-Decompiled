; ============================================================================
; Function: sub_FFF4490E
; Address:  0xFFF4490E - 0xFFF4498E (size=128 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF43F2F (sub_FFF43F29) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF4475F (sub_FFF4475F) [Code_Near_Call]
;   -> 0xFFF45465 (sub_FFF45465) [Code_Near_Call]
;   -> 0xFFF45519 (sub_FFF45519) [Code_Near_Call]
;   -> 0xFFF45FD5 (sub_FFF45FD5) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
; ============================================================================

sub_FFF4490E:
  ; XREF IN: 0xFFF43F2F(Code_Near_Call)
  FFF4490E  6E67              pushm   r6-r7
  FFF44910  5B16              movu.b  r1, r6
  FFF44912  394DFE            bsr.w   sub_FFF4475F  ; XREF OUT: 0xFFF4475F:sub_FFF4475F
  FFF44915  6607              mov.l   #0, r7
  FFF44917  6121              cmp     #2, r1
  FFF44919  2168              bne.b   loc_FFF44981  ; XREF OUT: 0xFFF44981:loc_FFF44981
  FFF4491B  6106              cmp     #0, r6
  FFF4491D  206C              beq.b   loc_FFF44989  ; XREF OUT: 0xFFF44989:loc_FFF44989
  FFF4491F  FB42E2E90000      mov.l   #byte_E9E2, r4  ; XREF OUT: 0x0000E9E2:byte_E9E2
  FFF44925  FB22C0DB0000      mov.l   #byte_DBC0, r2  ; XREF OUT: 0x0000DBC0:byte_DBC0
  FFF4492B  F420              btst    #0, [r2].b
  FFF4492D  FCF442            bmgeu   #5, [r4].b
  FFF44930  FB32C1DB0000      mov.l   #byte_DBC1, r3  ; XREF OUT: 0x0000DBC1:byte_DBC1
  FFF44936  F430              btst    #0, [r3].b
  FFF44938  FCF042            bmgeu   #4, [r4].b
  FFF4493B  FB52C2DB0000      mov.l   #byte_DBC2, r5  ; XREF OUT: 0x0000DBC2:byte_DBC2
  FFF44941  FB32E3E90000      mov.l   #byte_E9E3, r3  ; XREF OUT: 0x0000E9E3:byte_E9E3
  FFF44947  F457              btst    #7, [r5].b
  FFF44949  FCE032            bmgeu   #0, [r3].b
  FFF4494C  F456              btst    #6, [r5].b
  FFF4494E  FCF842            bmgeu   #6, [r4].b
  FFF44951  F455              btst    #5, [r5].b
  FFF44953  FCDB12            scgeu.l r1
  FFF44956  050F0B00          bsr.a   sub_FFF45465  ; XREF OUT: 0xFFF45465:sub_FFF45465
  FFF4495A  FB12B6DB0000      mov.l   #byte_DBB6, r1  ; XREF OUT: 0x0000DBB6:byte_DBB6
  FFF44960  FB22C3DB0000      mov.l   #byte_DBC3, r2  ; XREF OUT: 0x0000DBC3:byte_DBC3
  FFF44966  6683              mov.l   #8, r3
  FFF44968  6617              mov.l   #1, r7
  FFF4496A  7F8F              smovf
  FFF4496C  FB52CBDB0000      mov.l   #byte_DBCB, r5  ; XREF OUT: 0x0000DBCB:byte_DBCB
  FFF44972  5851              movu.b  [r5], r1
  FFF44974  05A50B00          bsr.a   sub_FFF45519  ; XREF OUT: 0xFFF45519:sub_FFF45519
  FFF44978  055D1600          bsr.a   sub_FFF45FD5  ; XREF OUT: 0xFFF45FD5:sub_FFF45FD5
  FFF4497C  058C9400          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
  FFF44980  09                bra.s   loc_FFF44989  ; XREF OUT: 0xFFF44989:loc_FFF44989
loc_FFF44981:
  ; XREF IN: 0xFFF44919(Code_Near_Jump)
  FFF44981  6111              cmp     #1, r1
  FFF44983  1E                bne.s   loc_FFF44989  ; XREF OUT: 0xFFF44989:loc_FFF44989
  FFF44984  6106              cmp     #0, r6
  FFF44986  13                beq.s   loc_FFF44989  ; XREF OUT: 0xFFF44989:loc_FFF44989
  FFF44987  6617              mov.l   #1, r7
loc_FFF44989:
  ; XREF IN: 0xFFF4491D(Code_Near_Jump), 0xFFF44980(Code_Near_Jump), 0xFFF44983(Code_Near_Jump), 0xFFF44986(Code_Near_Jump)
  FFF44989  EF71              mov.l   r7, r1
  FFF4498B  3F6702            rtsd    #8, r6-r7
