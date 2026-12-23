; ============================================================================
; Function: sub_FFF6D847
; Address:  0xFFF6D847 - 0xFFF6D873 (size=44 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6DCB8 (sub_FFF6DA93) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Call]
; ============================================================================

sub_FFF6D847:
  ; XREF IN: 0xFFF6DCB8(Code_Near_Call)
  FFF6D847  6E67              pushm   r6-r7
  FFF6D849  EF17              mov.l   r1, r7
  FFF6D84B  05AC84FC          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF6D84F  FB42B4200100      mov.l   #byte_120B4, r4  ; XREF OUT: 0x000120B4:byte_120B4
  FFF6D855  CC45              mov.b   [r4], r5
  FFF6D857  6616              mov.l   #1, r6
  FFF6D859  6105              cmp     #0, r5
  FFF6D85B  210F              bne.b   loc_FFF6D86A  ; XREF OUT: 0xFFF6D86A:loc_FFF6D86A
  FFF6D85D  F84402            mov.b   #2, [r4]
  FFF6D860  FB42BA200100      mov.l   #byte_120BA, r4  ; XREF OUT: 0x000120BA:byte_120BA
  FFF6D866  C347              mov.b   r7, [r4]
  FFF6D868  6606              mov.l   #0, r6
loc_FFF6D86A:
  ; XREF IN: 0xFFF6D85B(Code_Near_Jump)
  FFF6D86A  05AA84FC          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
  FFF6D86E  EF61              mov.l   r6, r1
  FFF6D870  3F6702            rtsd    #8, r6-r7
