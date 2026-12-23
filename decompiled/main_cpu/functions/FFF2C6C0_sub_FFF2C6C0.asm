; ============================================================================
; Function: sub_FFF2C6C0
; Address:  0xFFF2C6C0 - 0xFFF2C6CC (size=87 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF38E64 (sub_FFF38E64) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF3CA7C (sub_FFF3CA7C) [Code_Near_Call]
;   -> 0xFFF2C54B (sub_FFF2C54B) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF2C6C0..0xFFF2C6CC ---
sub_FFF2C6C0:
  ; XREF IN: 0xFFF38E64(Code_Near_Call)
  FFF2C6C0  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF2C6C6  5C45              movu.w  [r4], r5
  FFF2C6C8  5B51              movu.b  r5, r1
  FFF2C6CA  2EAB              bra.b   loc_FFF2C675  ; XREF OUT: 0xFFF2C675:loc_FFF2C675
; --- Chunk 0xFFF2C675..0xFFF2C6C0 ---
loc_FFF2C675:
  ; XREF IN: 0xFFF2C6CA(Code_Near_Jump)
  FFF2C675  5B11              movu.b  r1, r1
  FFF2C677  75421D            mov.l   #1Dh, r2
  FFF2C67A  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2C680  FDC314            shll    #3, r1, r4
  FFF2C683  4312              sub     r1, r2
  FFF2C685  4B45              add     r4, r5
  FFF2C687  5B24              movu.b  r2, r4
  FFF2C689  7255F100          add     #0F1h, r5, r5
  FFF2C68D  6603              mov.l   #0, r3
  FFF2C68F  2E0D              bra.b   loc_FFF2C69C  ; XREF OUT: 0xFFF2C69C:loc_FFF2C69C
loc_FFF2C691:
  ; XREF IN: 0xFFF2C69E(Code_Near_Jump)
  FFF2C691  E15502            mov.l   8[r5], [r5]
  FFF2C694  E5550301          mov.l   0Ch[r5], 4[r5]
  FFF2C698  6285              add     #8, r5
  FFF2C69A  6213              add     #1, r3
loc_FFF2C69C:
  ; XREF IN: 0xFFF2C68F(Code_Near_Jump)
  FFF2C69C  4743              cmp     r4, r3
  FFF2C69E  29F3              blt.b   loc_FFF2C691  ; XREF OUT: 0xFFF2C691:loc_FFF2C691
  FFF2C6A0  F85600            mov.l   #0, [r5]
  FFF2C6A3  3E5100            mov.l   #0, 4[r5]
  FFF2C6A6  05D60301          bsr.a   sub_FFF3CA7C  ; XREF OUT: 0xFFF3CA7C:sub_FFF3CA7C
  FFF2C6AA  FB4222340000      mov.l   #byte_3422, r4  ; XREF OUT: 0x00003422:byte_3422
  FFF2C6B0  5C45              movu.w  [r4], r5
  FFF2C6B2  5B51              movu.b  r5, r1
  FFF2C6B4  3997FE            bsr.w   sub_FFF2C54B  ; XREF OUT: 0xFFF2C54B:sub_FFF2C54B
  FFF2C6B7  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF2C6BD  F054              bset    #4, [r5].b
  FFF2C6BF  02                rts
