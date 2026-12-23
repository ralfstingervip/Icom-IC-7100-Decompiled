; ============================================================================
; Function: sub_FFF3B9CC
; Address:  0xFFF3B9CC - 0xFFF3B9D2 (size=24 bytes, chunks=2)
; Callees (1):
;   -> 0xFFF51310 (sub_FFF3B9AE) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF3B9CC..0xFFF3B9D2 ---
sub_FFF3B9CC:
  ; XREF IN: 0xFFF86CB8(Data_Offset)
  FFF3B9CC  66A1              mov.l   #0Ah, r1
  FFF3B9CE  04425901          bra.a   loc_FFF51310  ; XREF OUT: 0xFFF51310:loc_FFF51310
; --- Chunk 0xFFF51310..0xFFF51322 ---
loc_FFF51310:
  ; XREF IN: 0xFFF3B9B0(Code_Near_Jump), 0xFFF3B9B6(Code_Near_Jump), 0xFFF3B9BC(Code_Near_Jump), 0xFFF3B9C2(Code_Near_Jump), 0xFFF3B9C8(Code_Near_Jump), 0xFFF3B9CE(Code_Near_Jump)
  FFF51310  FB52C40C0000      mov.l   #byte_CC4, r5  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF51316  C751EC            mov.b   r1, 0ECh[r5]
  FFF51319  39C90A            bsr.w   sub_FFF51DE2  ; XREF OUT: 0xFFF51DE2:sub_FFF51DE2
  FFF5131C  6601              mov.l   #0, r1
  FFF5131E  043B74FD          bra.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
