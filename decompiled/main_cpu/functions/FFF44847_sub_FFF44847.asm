; ============================================================================
; Function: sub_FFF44847
; Address:  0xFFF44847 - 0xFFF448A2 (size=101 bytes, chunks=2)
; Callers (2):
;   <- 0xFFF36D5D (sub_FFF36D5D) [Code_Near_Call]
;   <- 0xFFF43791 (sub_FFF43768) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4475F (sub_FFF4475F) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF44847..0xFFF448A2 ---
sub_FFF44847:
  ; XREF IN: 0xFFF36D5D(Code_Near_Call), 0xFFF43791(Code_Near_Call)
  FFF44847  3918FF            bsr.w   sub_FFF4475F  ; XREF OUT: 0xFFF4475F:sub_FFF4475F
  FFF4484A  6111              cmp     #1, r1
  FFF4484C  2115              bne.b   loc_FFF44861  ; XREF OUT: 0xFFF44861:loc_FFF44861
  FFF4484E  FB42BFDB0000      mov.l   #byte_DBBF, r4  ; XREF OUT: 0x0000DBBF:byte_DBBF
  FFF44854  F84402            mov.b   #2, [r4]
  FFF44857  FB42DAE90000      mov.l   #byte_E9DA, r4  ; XREF OUT: 0x0000E9DA:byte_E9DA
  FFF4485D  F844FA            mov.b   #-6, [r4]
  FFF44860  02                rts
loc_FFF44861:
  ; XREF IN: 0xFFF4484C(Code_Near_Jump)
  FFF44861  FB42CCDB0000      mov.l   #byte_DBCC, r4  ; XREF OUT: 0x0000DBCC:byte_DBCC
  FFF44867  FB52E3E90000      mov.l   #byte_E9E3, r5  ; XREF OUT: 0x0000E9E3:byte_E9E3
  FFF4486D  F446              btst    #6, [r4].b
  FFF4486F  FCE852            bmgeu   #2, [r5].b
  FFF44872  F447              btst    #7, [r4].b
  FFF44874  FCE452            bmgeu   #1, [r5].b
  FFF44877  FB4270370000      mov.l   #byte_3770, r4  ; XREF OUT: 0x00003770:byte_3770
  FFF4487D  5C44              movu.w  [r4], r4
  FFF4487F  FB52CA3F0000      mov.l   #byte_3FCA, r5  ; XREF OUT: 0x00003FCA:byte_3FCA
  FFF44885  D354              mov.w   r4, [r5]
  FFF44887  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF4488D  B245              movu.b  8[r4], r5
  FFF4488F  64F5              and     #0Fh, r5
  FFF44891  6185              cmp     #8, r5
  FFF44893  1A                bne.s   loc_FFF4489D  ; XREF OUT: 0xFFF4489D:loc_FFF4489D
  FFF44894  FB52E2E90000      mov.l   #byte_E9E2, r5  ; XREF OUT: 0x0000E9E2:byte_E9E2
  FFF4489A  F457              btst    #7, [r5].b
  FFF4489C  1D                bne.s   loc_FFF448A1  ; XREF OUT: 0xFFF448A1:loc_FFF448A1
loc_FFF4489D:
  ; XREF IN: 0xFFF44893(Code_Near_Jump)
  FFF4489D  047916FF          bra.a   loc_FFF35F16  ; XREF OUT: 0xFFF35F16:loc_FFF35F16
loc_FFF448A1:
  ; XREF IN: 0xFFF4489C(Code_Near_Jump)
  FFF448A1  02                rts
; --- Chunk 0xFFF35F16..0xFFF35F20 ---
loc_FFF35F16:
  ; XREF IN: 0xFFF4489D(Code_Near_Jump)
  FFF35F16  FB42CEB10000      mov.l   #byte_B1CE, r4  ; XREF OUT: 0x0000B1CE:byte_B1CE
  FFF35F1C  F84401            mov.b   #1, [r4]
  FFF35F1F  02                rts
