; ============================================================================
; Function: sub_FFF1FD54
; Address:  0xFFF1FD54 - 0xFFF1FD6B (size=23 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1F914 (sub_FFF1F914) [Code_Near_Call]
; ============================================================================

sub_FFF1FD54:
  ; XREF IN: 0xFFF7F7BC(Data_Offset)
  FFF1FD54  FB226BFDF1FF      mov.l   #sub_FFF1FD6B, r2  ; XREF OUT: 0xFFF1FD6B:sub_FFF1FD6B
  FFF1FD5A  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF1FD60  FB3EFFFF00        mov.l   #byte_FFFF, r3  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF1FD65  39AFFB            bsr.w   sub_FFF1F914  ; XREF OUT: 0xFFF1F914:sub_FFF1F914
  FFF1FD68  6611              mov.l   #1, r1
  FFF1FD6A  02                rts
