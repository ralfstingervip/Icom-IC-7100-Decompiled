; ============================================================================
; Function: sub_FFF03664
; Address:  0xFFF03664 - 0xFFF03668 (size=26 bytes, chunks=2)
; Callers (2):
;   <- 0xFFF108F2 (sub_FFF107BA) [Code_Near_Call]
;   <- 0xFFF1DDCD (sub_FFF1DD75) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0364A (sub_FFF03660) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF03664..0xFFF03668 ---
sub_FFF03664:
  ; XREF IN: 0xFFF108F2(Code_Near_Call), 0xFFF1DDCD(Code_Near_Call), 0xFFF7FAAC(Data_Offset)
  FFF03664  6601              mov.l   #0, r1
  FFF03666  2EE4              bra.b   loc_FFF0364A  ; XREF OUT: 0xFFF0364A:loc_FFF0364A
; --- Chunk 0xFFF0364A..0xFFF03660 ---
loc_FFF0364A:
  ; XREF IN: 0xFFF03662(Code_Near_Jump), 0xFFF03666(Code_Near_Jump)
  FFF0364A  5B11              movu.b  r1, r1
  FFF0364C  395903            bsr.w   sub_FFF039A5  ; XREF OUT: 0xFFF039A5:sub_FFF039A5
  FFF0364F  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF03655  5845              movu.b  [r4], r5
  FFF03657  6611              mov.l   #1, r1
  FFF03659  6105              cmp     #0, r5
  FFF0365B  1C                bne.s   loc_FFF0365F  ; XREF OUT: 0xFFF0365F:loc_FFF0365F
  FFF0365C  754112            mov.l   #12h, r1
loc_FFF0365F:
  ; XREF IN: 0xFFF0365B(Code_Near_Jump)
  FFF0365F  02                rts
