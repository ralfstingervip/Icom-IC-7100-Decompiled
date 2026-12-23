; ============================================================================
; Function: sub_FFF6EAEE
; Address:  0xFFF6EAEE - 0xFFF6EB38 (size=74 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6E57A (sub_FFF6E4E3) [Code_Near_Call]
;   <- 0xFFF6E716 (sub_FFF6E6FD) [Code_Near_Jump]
; Callees (3):
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF6EA3E (sub_FFF6EA3E) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Jump]
; ============================================================================

sub_FFF6EAEE:
  ; XREF IN: 0xFFF6E57A(Code_Near_Call), 0xFFF6E716(Code_Near_Jump)
  FFF6EAEE  7EA6              push.l  r6
  FFF6EAF0  5B16              movu.b  r1, r6
  FFF6EAF2  6106              cmp     #0, r6
  FFF6EAF4  2119              bne.b   loc_FFF6EB0D  ; XREF OUT: 0xFFF6EB0D:loc_FFF6EB0D
  FFF6EAF6  050172FC          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF6EAFA  FB427B270100      mov.l   #byte_1277B, r4  ; XREF OUT: 0x0001277B:byte_1277B
  FFF6EB00  C346              mov.b   r6, [r4]
  FFF6EB02  FB427A270100      mov.l   #byte_1277A, r4  ; XREF OUT: 0x0001277A:byte_1277A
  FFF6EB08  F84400            mov.b   #0, [r4]
  FFF6EB0B  2E27              bra.b   loc_FFF6EB32  ; XREF OUT: 0xFFF6EB32:loc_FFF6EB32
loc_FFF6EB0D:
  ; XREF IN: 0xFFF6EAF4(Code_Near_Jump)
  FFF6EB0D  6601              mov.l   #0, r1
  FFF6EB0F  6126              cmp     #2, r6
  FFF6EB11  19                bne.s   loc_FFF6EB1A  ; XREF OUT: 0xFFF6EB1A:loc_FFF6EB1A
  FFF6EB12  FB427C270100      mov.l   #byte_1277C, r4  ; XREF OUT: 0x0001277C:byte_1277C
  FFF6EB18  5841              movu.b  [r4], r1
loc_FFF6EB1A:
  ; XREF IN: 0xFFF6EB11(Code_Near_Jump)
  FFF6EB1A  3924FF            bsr.w   sub_FFF6EA3E  ; XREF OUT: 0xFFF6EA3E:sub_FFF6EA3E
  FFF6EB1D  05DA71FC          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF6EB21  FB427B270100      mov.l   #byte_1277B, r4  ; XREF OUT: 0x0001277B:byte_1277B
  FFF6EB27  C346              mov.b   r6, [r4]
  FFF6EB29  FB427A270100      mov.l   #byte_1277A, r4  ; XREF OUT: 0x0001277A:byte_1277A
  FFF6EB2F  F844FF            mov.b   #-1, [r4]
loc_FFF6EB32:
  ; XREF IN: 0xFFF6EB0B(Code_Near_Jump)
  FFF6EB32  7EB6              pop     r6
  FFF6EB34  04E071FC          bra.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
