; ============================================================================
; Function: sub_FFF36D5D
; Address:  0xFFF36D5D - 0xFFF36D8F (size=50 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF36D36 (sub_FFF36D10) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF44847 (sub_FFF44847) [Code_Near_Call]
;   -> 0xFFF2ACBA (sub_FFF2ACBA) [Code_Near_Call]
;   -> 0xFFF3ED23 (sub_FFF3ED23) [Code_Near_Call]
;   -> 0xFFF3F0DB (sub_FFF3F0DB) [Code_Near_Call]
;   -> 0xFFF04D5B (sub_FFF04D5B) [Code_Near_Jump]
; ============================================================================

sub_FFF36D5D:
  ; XREF IN: 0xFFF36D36(Code_Near_Call)
  FFF36D5D  05EADA00          bsr.a   sub_FFF44847  ; XREF OUT: 0xFFF44847:sub_FFF44847
  FFF36D61  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF36D67  594534            movu.b  34h[r4], r5
  FFF36D6A  6865              shlr    #6, r5
  FFF36D6C  5B55              movu.b  r5, r5
  FFF36D6E  6115              cmp     #1, r5
  FFF36D70  2110              bne.b   loc_FFF36D80  ; XREF OUT: 0xFFF36D80:loc_FFF36D80
  FFF36D72  6601              mov.l   #0, r1
  FFF36D74  05463FFF          bsr.a   sub_FFF2ACBA  ; XREF OUT: 0xFFF2ACBA:sub_FFF2ACBA
  FFF36D78  6601              mov.l   #0, r1
  FFF36D7A  05A97F00          bsr.a   sub_FFF3ED23  ; XREF OUT: 0xFFF3ED23:sub_FFF3ED23
  FFF36D7E  2E0D              bra.b   loc_FFF36D8B  ; XREF OUT: 0xFFF36D8B:loc_FFF36D8B
loc_FFF36D80:
  ; XREF IN: 0xFFF36D70(Code_Near_Jump)
  FFF36D80  6125              cmp     #2, r5
  FFF36D82  19                bne.s   loc_FFF36D8B  ; XREF OUT: 0xFFF36D8B:loc_FFF36D8B
  FFF36D83  6602              mov.l   #0, r2
  FFF36D85  EF21              mov.l   r2, r1
  FFF36D87  05548300          bsr.a   sub_FFF3F0DB  ; XREF OUT: 0xFFF3F0DB:sub_FFF3F0DB
loc_FFF36D8B:
  ; XREF IN: 0xFFF36D7E(Code_Near_Jump), 0xFFF36D82(Code_Near_Jump)
  FFF36D8B  04D0DFFC          bra.a   sub_FFF04D5B  ; XREF OUT: 0xFFF04D5B:sub_FFF04D5B
