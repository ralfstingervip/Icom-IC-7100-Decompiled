; ============================================================================
; Function: sub_FFF1DD75
; Address:  0xFFF1DD75 - 0xFFF1DE03 (size=142 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1DED9 (sub_FFF1DECF) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF0346F (sub_FFF0346F) [Code_Near_Call]
;   -> 0xFFF0345A (sub_FFF0345A) [Code_Near_Call]
;   -> 0xFFF03664 (sub_FFF03664) [Code_Near_Call]
;   -> 0xFFF03660 (sub_FFF03660) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
; ============================================================================

sub_FFF1DD75:
  ; XREF IN: 0xFFF1DED9(Code_Near_Call)
  FFF1DD75  6E67              pushm   r6-r7
  FFF1DD77  FB12FEAA0000      mov.l   #byte_AAFE, r1  ; XREF OUT: 0x0000AAFE:byte_AAFE
  FFF1DD7D  FB42FDAA0000      mov.l   #byte_AAFD, r4  ; XREF OUT: 0x0000AAFD:byte_AAFD
  FFF1DD83  5815              movu.b  [r1], r5
  FFF1DD85  5842              movu.b  [r4], r2
  FFF1DD87  6606              mov.l   #0, r6
  FFF1DD89  4752              cmp     r5, r2
  FFF1DD8B  204F              beq.b   loc_FFF1DDDA  ; XREF OUT: 0xFFF1DDDA:loc_FFF1DDDA
  FFF1DD8D  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF1DD93  FF0752            sub     r5, r2, r7
  FFF1DD96  5845              movu.b  [r4], r5
  FFF1DD98  C312              mov.b   r2, [r1]
  FFF1DD9A  6115              cmp     #1, r5
  FFF1DD9C  2010              beq.b   loc_FFF1DDAC  ; XREF OUT: 0xFFF1DDAC:loc_FFF1DDAC
  FFF1DD9E  CF75              mov.b   r7, r5
  FFF1DDA0  754615            mov.l   #15h, r6
  FFF1DDA3  6105              cmp     #0, r5
  FFF1DDA5  2959              blt.b   loc_FFF1DDFE  ; XREF OUT: 0xFFF1DDFE:loc_FFF1DDFE
  FFF1DDA7  754614            mov.l   #14h, r6
  FFF1DDAA  2E54              bra.b   loc_FFF1DDFE  ; XREF OUT: 0xFFF1DDFE:loc_FFF1DDFE
loc_FFF1DDAC:
  ; XREF IN: 0xFFF1DD9C(Code_Near_Jump)
  FFF1DDAC  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF1DDB2  5845              movu.b  [r4], r5
  FFF1DDB4  6105              cmp     #0, r5
  FFF1DDB6  2024              beq.b   loc_FFF1DDDA  ; XREF OUT: 0xFFF1DDDA:loc_FFF1DDDA
  FFF1DDB8  05B756FE          bsr.a   sub_FFF0346F  ; XREF OUT: 0xFFF0346F:sub_FFF0346F
  FFF1DDBC  6101              cmp     #0, r1
  FFF1DDBE  19                bne.s   loc_FFF1DDC7  ; XREF OUT: 0xFFF1DDC7:loc_FFF1DDC7
  FFF1DDBF  059B56FE          bsr.a   sub_FFF0345A  ; XREF OUT: 0xFFF0345A:sub_FFF0345A
  FFF1DDC3  6101              cmp     #0, r1
  FFF1DDC5  2115              bne.b   loc_FFF1DDDA  ; XREF OUT: 0xFFF1DDDA:loc_FFF1DDDA
loc_FFF1DDC7:
  ; XREF IN: 0xFFF1DDBE(Code_Near_Jump)
  FFF1DDC7  CF75              mov.b   r7, r5
  FFF1DDC9  6105              cmp     #0, r5
  FFF1DDCB  2807              bge.b   loc_FFF1DDD2  ; XREF OUT: 0xFFF1DDD2:loc_FFF1DDD2
  FFF1DDCD  059758FE          bsr.a   sub_FFF03664  ; XREF OUT: 0xFFF03664:sub_FFF03664
  FFF1DDD1  0D                bra.s   loc_FFF1DDD6  ; XREF OUT: 0xFFF1DDD6:loc_FFF1DDD6
loc_FFF1DDD2:
  ; XREF IN: 0xFFF1DDCB(Code_Near_Jump)
  FFF1DDD2  058E58FE          bsr.a   sub_FFF03660  ; XREF OUT: 0xFFF03660:sub_FFF03660
loc_FFF1DDD6:
  ; XREF IN: 0xFFF1DDD1(Code_Near_Jump)
  FFF1DDD6  05FA7DFE          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
loc_FFF1DDDA:
  ; XREF IN: 0xFFF1DD8B(Code_Near_Jump), 0xFFF1DDB6(Code_Near_Jump), 0xFFF1DDC5(Code_Near_Jump)
  FFF1DDDA  FB1200AB0000      mov.l   #byte_AB00, r1  ; XREF OUT: 0x0000AB00:byte_AB00
  FFF1DDE0  FB42FFAA0000      mov.l   #byte_AAFF, r4  ; XREF OUT: 0x0000AAFF:byte_AAFF
  FFF1DDE6  5815              movu.b  [r1], r5
  FFF1DDE8  5842              movu.b  [r4], r2
  FFF1DDEA  4752              cmp     r5, r2
  FFF1DDEC  2012              beq.b   loc_FFF1DDFE  ; XREF OUT: 0xFFF1DDFE:loc_FFF1DDFE
  FFF1DDEE  C312              mov.b   r2, [r1]
  FFF1DDF0  4352              sub     r5, r2
  FFF1DDF2  CF25              mov.b   r2, r5
  FFF1DDF4  754617            mov.l   #17h, r6
  FFF1DDF7  6105              cmp     #0, r5
  FFF1DDF9  2905              blt.b   loc_FFF1DDFE  ; XREF OUT: 0xFFF1DDFE:loc_FFF1DDFE
  FFF1DDFB  754616            mov.l   #16h, r6
loc_FFF1DDFE:
  ; XREF IN: 0xFFF1DDA5(Code_Near_Jump), 0xFFF1DDAA(Code_Near_Jump), 0xFFF1DDEC(Code_Near_Jump), 0xFFF1DDF9(Code_Near_Jump)
  FFF1DDFE  EF61              mov.l   r6, r1
  FFF1DE00  3F6702            rtsd    #8, r6-r7
