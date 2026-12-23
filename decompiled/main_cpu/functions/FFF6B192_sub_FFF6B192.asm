; ============================================================================
; Function: sub_FFF6B192
; Address:  0xFFF6B192 - 0xFFF6B1BC (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1EB0E (sub_FFF1E125) [Code_Near_Call]
; ============================================================================

sub_FFF6B192:
  ; XREF IN: 0xFFF1EB0E(Code_Near_Call)
  FFF6B192  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF6B198  B94D              movu.w  0Ah[r4], r5
  FFF6B19A  6611              mov.l   #1, r1
  FFF6B19C  755572            cmp     #72h, r5 ; 'r'
  FFF6B19F  200F              beq.b   loc_FFF6B1AE  ; XREF OUT: 0xFFF6B1AE:loc_FFF6B1AE
  FFF6B1A1  755573            cmp     #73h, r5 ; 's'
  FFF6B1A4  12                beq.s   loc_FFF6B1AE  ; XREF OUT: 0xFFF6B1AE:loc_FFF6B1AE
  FFF6B1A5  755534            cmp     #34h, r5 ; '4'
  FFF6B1A8  16                beq.s   loc_FFF6B1AE  ; XREF OUT: 0xFFF6B1AE:loc_FFF6B1AE
  FFF6B1A9  755535            cmp     #35h, r5 ; '5'
  FFF6B1AC  210F              bne.b   loc_FFF6B1BB  ; XREF OUT: 0xFFF6B1BB:loc_FFF6B1BB
loc_FFF6B1AE:
  ; XREF IN: 0xFFF6B19F(Code_Near_Jump), 0xFFF6B1A4(Code_Near_Jump), 0xFFF6B1A8(Code_Near_Jump)
  FFF6B1AE  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6B1B4  5845              movu.b  [r4], r5
  FFF6B1B6  6105              cmp     #0, r5
  FFF6B1B8  13                beq.s   loc_FFF6B1BB  ; XREF OUT: 0xFFF6B1BB:loc_FFF6B1BB
  FFF6B1B9  6601              mov.l   #0, r1
loc_FFF6B1BB:
  ; XREF IN: 0xFFF6B1AC(Code_Near_Jump), 0xFFF6B1B8(Code_Near_Jump)
  FFF6B1BB  02                rts
