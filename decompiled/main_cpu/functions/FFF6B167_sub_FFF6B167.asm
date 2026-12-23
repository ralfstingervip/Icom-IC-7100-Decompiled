; ============================================================================
; Function: sub_FFF6B167
; Address:  0xFFF6B167 - 0xFFF6B192 (size=43 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Jump]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Jump]
; ============================================================================

sub_FFF6B167:
  ; XREF IN: 0xFFF7FC00(Data_Offset)
  FFF6B167  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF6B16D  5A453001          movu.b  130h[r4], r5
  FFF6B171  6115              cmp     #1, r5
  FFF6B173  2014              beq.b   loc_FFF6B187  ; XREF OUT: 0xFFF6B187:loc_FFF6B187
  FFF6B175  FB42D41A0100      mov.l   #byte_11AD4, r4  ; XREF OUT: 0x00011AD4:byte_11AD4
  FFF6B17B  5845              movu.b  [r4], r5
  FFF6B17D  6115              cmp     #1, r5
  FFF6B17F  10                beq.s   loc_FFF6B187  ; XREF OUT: 0xFFF6B187:loc_FFF6B187
  FFF6B180  75413C            mov.l   #3Ch, r1 ; '<'
  FFF6B183  046A0FFD          bra.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF6B187:
  ; XREF IN: 0xFFF6B173(Code_Near_Jump), 0xFFF6B17F(Code_Near_Jump)
  FFF6B187  6603              mov.l   #0, r3
  FFF6B189  6612              mov.l   #1, r2
  FFF6B18B  754147            mov.l   #47h, r1 ; 'G'
  FFF6B18E  04205EFA          bra.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
