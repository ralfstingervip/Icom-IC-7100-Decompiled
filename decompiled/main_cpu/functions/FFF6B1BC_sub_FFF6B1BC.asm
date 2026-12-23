; ============================================================================
; Function: sub_FFF6B1BC
; Address:  0xFFF6B1BC - 0xFFF6B22F (size=118 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF3C008 (sub_FFF3BF6F) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF6B465 (sub_FFF6B465) [Code_Near_Jump]
;   -> 0xFFF6BCC2 (sub_FFF6BCC2) [Code_Near_Call]
;   -> 0xFFF6BEEC (sub_FFF6BEEC) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF6B1BC..0xFFF6B22F ---
sub_FFF6B1BC:
  ; XREF IN: 0xFFF3C008(Code_Near_Call)
  FFF6B1BC  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF6B1C2  B94D              movu.w  0Ah[r4], r5
  FFF6B1C4  755572            cmp     #72h, r5 ; 'r'
  FFF6B1C7  16                beq.s   loc_FFF6B1CD  ; XREF OUT: 0xFFF6B1CD:loc_FFF6B1CD
  FFF6B1C8  755573            cmp     #73h, r5 ; 's'
  FFF6B1CB  2112              bne.b   loc_FFF6B1DD  ; XREF OUT: 0xFFF6B1DD:loc_FFF6B1DD
loc_FFF6B1CD:
  ; XREF IN: 0xFFF6B1C7(Code_Near_Jump)
  FFF6B1CD  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6B1D3  5845              movu.b  [r4], r5
  FFF6B1D5  6105              cmp     #0, r5
  FFF6B1D7  2157              bne.b   loc_FFF6B22E  ; XREF OUT: 0xFFF6B22E:loc_FFF6B22E
  FFF6B1D9  F84431            mov.b   #31h, [r4] ; '1'
  FFF6B1DC  02                rts
loc_FFF6B1DD:
  ; XREF IN: 0xFFF6B1CB(Code_Near_Jump)
  FFF6B1DD  755534            cmp     #34h, r5 ; '4'
  FFF6B1E0  2111              bne.b   loc_FFF6B1F1  ; XREF OUT: 0xFFF6B1F1:loc_FFF6B1F1
  FFF6B1E2  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6B1E8  5845              movu.b  [r4], r5
  FFF6B1EA  6105              cmp     #0, r5
  FFF6B1EC  2142              bne.b   loc_FFF6B22E  ; XREF OUT: 0xFFF6B22E:loc_FFF6B22E
  FFF6B1EE  387702            bra.w   sub_FFF6B465  ; XREF OUT: 0xFFF6B465:sub_FFF6B465
loc_FFF6B1F1:
  ; XREF IN: 0xFFF6B1E0(Code_Near_Jump)
  FFF6B1F1  755535            cmp     #35h, r5 ; '5'
  FFF6B1F4  2112              bne.b   loc_FFF6B206  ; XREF OUT: 0xFFF6B206:loc_FFF6B206
  FFF6B1F6  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6B1FC  5845              movu.b  [r4], r5
  FFF6B1FE  6105              cmp     #0, r5
  FFF6B200  212E              bne.b   loc_FFF6B22E  ; XREF OUT: 0xFFF6B22E:loc_FFF6B22E
  FFF6B202  F84430            mov.b   #30h, [r4] ; '0'
  FFF6B205  02                rts
loc_FFF6B206:
  ; XREF IN: 0xFFF6B1F4(Code_Near_Jump)
  FFF6B206  755536            cmp     #36h, r5 ; '6'
  FFF6B209  211A              bne.b   loc_FFF6B223  ; XREF OUT: 0xFFF6B223:loc_FFF6B223
  FFF6B20B  39B70A            bsr.w   sub_FFF6BCC2  ; XREF OUT: 0xFFF6BCC2:sub_FFF6BCC2
  FFF6B20E  FB42D81A0000      mov.l   #byte_1AD8, r4  ; XREF OUT: 0x00001AD8:byte_1AD8
  FFF6B214  BACD              movu.w  16h[r4], r5
  FFF6B216  FB3284220000      mov.l   #byte_2284, r3  ; XREF OUT: 0x00002284:byte_2284
  FFF6B21C  90B5              mov.w   r5, 4[r3]
  FFF6B21E  6A25              shar    #2, r5
  FFF6B220  90BD              mov.w   r5, 6[r3]
  FFF6B222  02                rts
loc_FFF6B223:
  ; XREF IN: 0xFFF6B209(Code_Near_Jump)
  FFF6B223  755538            cmp     #38h, r5 ; '8'
  FFF6B226  15                beq.s   loc_FFF6B22B  ; XREF OUT: 0xFFF6B22B:loc_FFF6B22B
  FFF6B227  75553C            cmp     #3Ch, r5 ; '<'
  FFF6B22A  1C                bne.s   loc_FFF6B22E  ; XREF OUT: 0xFFF6B22E:loc_FFF6B22E
loc_FFF6B22B:
  ; XREF IN: 0xFFF6B226(Code_Near_Jump)
  FFF6B22B  383B0C            bra.w   loc_FFF6BE66  ; XREF OUT: 0xFFF6BE66:loc_FFF6BE66
loc_FFF6B22E:
  ; XREF IN: 0xFFF6B1D7(Code_Near_Jump), 0xFFF6B1EC(Code_Near_Jump), 0xFFF6B200(Code_Near_Jump), 0xFFF6B22A(Code_Near_Jump)
  FFF6B22E  02                rts
; --- Chunk 0xFFF6BE66..0xFFF6BE69 ---
loc_FFF6BE66:
  ; XREF IN: 0xFFF6B22B(Code_Near_Jump)
  FFF6BE66  388600            bra.w   sub_FFF6BEEC  ; XREF OUT: 0xFFF6BEEC:sub_FFF6BEEC
