; ============================================================================
; Function: sub_FFF17286
; Address:  0xFFF17286 - 0xFFF1731D (size=151 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF23C86 (sub_FFF23C03) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF16D5A (sub_FFF16D5A) [Code_Near_Call]
; ============================================================================

sub_FFF17286:
  ; XREF IN: 0xFFF23C86(Code_Near_Call)
  FFF17286  6E68              pushm   r6-r8
  FFF17288  FB720C060000      mov.l   #byte_60C, r7  ; XREF OUT: 0x0000060C:byte_60C
  FFF1728E  FB6216060000      mov.l   #byte_616, r6  ; XREF OUT: 0x00000616:byte_616
  FFF17294  EF71              mov.l   r7, r1
  FFF17296  EF62              mov.l   r6, r2
  FFF17298  66A3              mov.l   #0Ah, r3
  FFF1729A  7F8F              smovf
  FFF1729C  6605              mov.l   #0, r5
  FFF1729E  FB8248060000      mov.l   #byte_648, r8  ; XREF OUT: 0x00000648:byte_648
  FFF172A4  C78505            mov.b   r5, 5[r8]
  FFF172A7  C78506            mov.b   r5, 6[r8]
  FFF172AA  598509            movu.b  9[r8], r5
  FFF172AD  6185              cmp     #8, r5
  FFF172AF  211E              bne.b   loc_FFF172CD  ; XREF OUT: 0xFFF172CD:loc_FFF172CD
  FFF172B1  5865              movu.b  [r6], r5
  FFF172B3  75552D            cmp     #2Dh, r5 ; '-'
  FFF172B6  210F              bne.b   loc_FFF172C5  ; XREF OUT: 0xFFF172C5:loc_FFF172C5
  FFF172B8  F9840700          mov.b   #0, 7[r8]
  FFF172BC  399EFA            bsr.w   sub_FFF16D5A  ; XREF OUT: 0xFFF16D5A:sub_FFF16D5A
  FFF172BF  F9840600          mov.b   #0, 6[r8]
  FFF172C3  2E51              bra.b   loc_FFF17314  ; XREF OUT: 0xFFF17314:loc_FFF17314
loc_FFF172C5:
  ; XREF IN: 0xFFF172B6(Code_Near_Jump)
  FFF172C5  F9840701          mov.b   #1, 7[r8]
  FFF172C9  C067              mov.b   [r6], [r7]
  FFF172CB  2E49              bra.b   loc_FFF17314  ; XREF OUT: 0xFFF17314:loc_FFF17314
loc_FFF172CD:
  ; XREF IN: 0xFFF172AF(Code_Near_Jump)
  FFF172CD  598304            movu.b  4[r8], r3
  FFF172D0  6115              cmp     #1, r5
  FFF172D2  213C              bne.b   loc_FFF1730E  ; XREF OUT: 0xFFF1730E:loc_FFF1730E
  FFF172D4  F9840800          mov.b   #0, 8[r8]
  FFF172D8  EF71              mov.l   r7, r1
  FFF172DA  EF62              mov.l   r6, r2
  FFF172DC  7F8F              smovf
  FFF172DE  FB122A060000      mov.l   #byte_62A, r1  ; XREF OUT: 0x0000062A:byte_62A
  FFF172E4  598304            movu.b  4[r8], r3
  FFF172E7  FB2234060000      mov.l   #byte_634, r2  ; XREF OUT: 0x00000634:byte_634
  FFF172ED  7F8F              smovf
  FFF172EF  FB1220060000      mov.l   #byte_620, r1  ; XREF OUT: 0x00000620:byte_620
  FFF172F5  EF62              mov.l   r6, r2
  FFF172F7  66A3              mov.l   #0Ah, r3
  FFF172F9  7F8F              smovf
  FFF172FB  FB123E060000      mov.l   #byte_63E, r1  ; XREF OUT: 0x0000063E:byte_63E
  FFF17301  FB2234060000      mov.l   #byte_634, r2  ; XREF OUT: 0x00000634:byte_634
  FFF17307  66A3              mov.l   #0Ah, r3
  FFF17309  7F8F              smovf
  FFF1730B  E387              mov.l   r7, [r8]
  FFF1730D  0F                bra.s   loc_FFF17314  ; XREF OUT: 0xFFF17314:loc_FFF17314
loc_FFF1730E:
  ; XREF IN: 0xFFF172D2(Code_Near_Jump)
  FFF1730E  EF71              mov.l   r7, r1
  FFF17310  EF62              mov.l   r6, r2
  FFF17312  7F8F              smovf
loc_FFF17314:
  ; XREF IN: 0xFFF172C3(Code_Near_Jump), 0xFFF172CB(Code_Near_Jump), 0xFFF1730D(Code_Near_Jump)
  FFF17314  C5880B0A          mov.b   0Bh[r8], 0Ah[r8]
  FFF17318  6631              mov.l   #3, r1
  FFF1731A  3F6803            rtsd    #0Ch, r6-r8
