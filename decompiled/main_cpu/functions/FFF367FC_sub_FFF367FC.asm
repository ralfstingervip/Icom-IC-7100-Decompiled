; ============================================================================
; Function: sub_FFF367FC
; Address:  0xFFF367FC - 0xFFF36857 (size=91 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BCF4 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF3ED23 (sub_FFF3ED23) [Code_Near_Call]
;   -> 0xFFF2ACBA (sub_FFF2ACBA) [Code_Near_Call]
;   -> 0xFFF3ED23 (sub_FFF3ED23) [Code_Near_Jump]
;   -> 0xFFF3F0DB (sub_FFF3F0DB) [Code_Near_Jump]
; ============================================================================

sub_FFF367FC:
  ; XREF IN: 0xFFF1BCF4(Code_Near_Call)
  FFF367FC  FB52CFB10000      mov.l   #byte_B1CF, r5  ; XREF OUT: 0x0000B1CF:byte_B1CF
  FFF36802  F05F              bclr    #7, [r5].b
  FFF36804  F05E              bclr    #6, [r5].b
  FFF36806  FB526FDA0000      mov.l   #byte_DA6F, r5  ; XREF OUT: 0x0000DA6F:byte_DA6F
  FFF3680C  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF36812  3C5200            mov.b   #0, 2[r5]
  FFF36815  594534            movu.b  34h[r4], r5
  FFF36818  6865              shlr    #6, r5
  FFF3681A  5B55              movu.b  r5, r5
  FFF3681C  6115              cmp     #1, r5
  FFF3681E  211F              bne.b   loc_FFF3683D  ; XREF OUT: 0xFFF3683D:loc_FFF3683D
  FFF36820  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF36826  F5564A            btst    #6, 4Ah[r5].b
  FFF36829  202D              beq.b   loc_FFF36856  ; XREF OUT: 0xFFF36856:loc_FFF36856
  FFF3682B  6611              mov.l   #1, r1
  FFF3682D  05F68400          bsr.a   sub_FFF3ED23  ; XREF OUT: 0xFFF3ED23:sub_FFF3ED23
  FFF36831  6601              mov.l   #0, r1
  FFF36833  058744FF          bsr.a   sub_FFF2ACBA  ; XREF OUT: 0xFFF2ACBA:sub_FFF2ACBA
  FFF36837  6601              mov.l   #0, r1
  FFF36839  04EA8400          bra.a   sub_FFF3ED23  ; XREF OUT: 0xFFF3ED23:sub_FFF3ED23
loc_FFF3683D:
  ; XREF IN: 0xFFF3681E(Code_Near_Jump)
  FFF3683D  6125              cmp     #2, r5
  FFF3683F  2117              bne.b   loc_FFF36856  ; XREF OUT: 0xFFF36856:loc_FFF36856
  FFF36841  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF36847  5A45B105          movu.b  5B1h[r4], r5
  FFF3684B  6105              cmp     #0, r5
  FFF3684D  19                bne.s   loc_FFF36856  ; XREF OUT: 0xFFF36856:loc_FFF36856
  FFF3684E  6602              mov.l   #0, r2
  FFF36850  6611              mov.l   #1, r1
  FFF36852  04898800          bra.a   sub_FFF3F0DB  ; XREF OUT: 0xFFF3F0DB:sub_FFF3F0DB
loc_FFF36856:
  ; XREF IN: 0xFFF36829(Code_Near_Jump), 0xFFF3683F(Code_Near_Jump), 0xFFF3684D(Code_Near_Jump)
  FFF36856  02                rts
