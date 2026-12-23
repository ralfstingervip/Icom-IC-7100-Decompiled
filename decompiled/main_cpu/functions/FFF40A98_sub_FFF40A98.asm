; ============================================================================
; Function: sub_FFF40A98
; Address:  0xFFF40A98 - 0xFFF40B48 (size=176 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF407CA (sub_FFF407CA) [Code_Near_Jump]
; Callees (3):
;   -> 0xFFF40E55 (sub_FFF40E55) [Code_Near_Call]
;   -> 0xFFF40A69 (sub_FFF40A69) [Code_Near_Call]
;   -> 0xFFF40898 (sub_FFF40898) [Code_Near_Call]
; ============================================================================

sub_FFF40A98:
  ; XREF IN: 0xFFF407CA(Code_Near_Jump)
  FFF40A98  39BD03            bsr.w   sub_FFF40E55  ; XREF OUT: 0xFFF40E55:sub_FFF40E55
  FFF40A9B  7EA6              push.l  r6
  FFF40A9D  FB62340A0000      mov.l   #byte_A34, r6  ; XREF OUT: 0x00000A34:byte_A34
  FFF40AA3  596555            movu.b  55h[r6], r5
  FFF40AA6  6125              cmp     #2, r5
  FFF40AA8  16                beq.s   loc_FFF40AAE  ; XREF OUT: 0xFFF40AAE:loc_FFF40AAE
  FFF40AA9  6185              cmp     #8, r5
  FFF40AAB  3B9A00            bne.w   loc_FFF40B45  ; XREF OUT: 0xFFF40B45:loc_FFF40B45
loc_FFF40AAE:
  ; XREF IN: 0xFFF40AA8(Code_Near_Jump)
  FFF40AAE  596560            movu.b  60h[r6], r5
  FFF40AB1  59635F            movu.b  5Fh[r6], r3
  FFF40AB4  4753              cmp     r5, r3
  FFF40AB6  3A8F00            beq.w   loc_FFF40B45  ; XREF OUT: 0xFFF40B45:loc_FFF40B45
  FFF40AB9  EF52              mov.l   r5, r2
  FFF40ABB  5961C5            movu.b  0C5h[r6], r1
  FFF40ABE  ED642E            mov.l   0B8h[r6], r4
  FFF40AC1  716F57            add     #57h, r6, r15 ; 'W'
loc_FFF40AC4:
  ; XREF IN: 0xFFF40ADD(Code_Near_Jump)
  FFF40AC4  5B22              movu.b  r2, r2
  FFF40AC6  FEC2F5            movu.b  [r2, r15], r5
  FFF40AC9  6814              shlr    #1, r4
  FFF40ACB  6D65              shll    #16h, r5
  FFF40ACD  5B11              movu.b  r1, r1
  FFF40ACF  4B54              add     r5, r4
  FFF40AD1  6101              cmp     #0, r1
  FFF40AD3  2B04              ble.b   loc_FFF40AD7  ; XREF OUT: 0xFFF40AD7:loc_FFF40AD7
  FFF40AD5  6011              sub     #1, r1
loc_FFF40AD7:
  ; XREF IN: 0xFFF40AD3(Code_Near_Jump)
  FFF40AD7  6212              add     #1, r2
  FFF40AD9  6472              and     #7, r2
  FFF40ADB  4723              cmp     r2, r3
  FFF40ADD  21E7              bne.b   loc_FFF40AC4  ; XREF OUT: 0xFFF40AC4:loc_FFF40AC4
  FFF40ADF  C761C5            mov.b   r1, 0C5h[r6]
  FFF40AE2  FD8B41            shlr    #0Bh, r4, r1
  FFF40AE5  E7642E            mov.l   r4, 0B8h[r6]
  FFF40AE8  C76260            mov.b   r2, 60h[r6]
  FFF40AEB  7621FF0F          and     #0FFFh, r1
  FFF40AEF  397AFF            bsr.w   sub_FFF40A69  ; XREF OUT: 0xFFF40A69:sub_FFF40A69
  FFF40AF2  6111              cmp     #1, r1
  FFF40AF4  212D              bne.b   loc_FFF40B21  ; XREF OUT: 0xFFF40B21:loc_FFF40B21
  FFF40AF6  5965C8            movu.b  0C8h[r6], r5
  FFF40AF9  6115              cmp     #1, r5
  FFF40AFB  201C              beq.b   loc_FFF40B17  ; XREF OUT: 0xFFF40B17:loc_FFF40B17
  FFF40AFD  5965C6            movu.b  0C6h[r6], r5
  FFF40B00  6215              add     #1, r5
  FFF40B02  C765C6            mov.b   r5, 0C6h[r6]
  FFF40B05  5B55              movu.b  r5, r5
  FFF40B07  4565BF            cmp     0BFh[r6], r5
  FFF40B0A  2B3B              ble.b   loc_FFF40B45  ; XREF OUT: 0xFFF40B45:loc_FFF40B45
  FFF40B0C  5965C5            movu.b  0C5h[r6], r5
  FFF40B0F  6105              cmp     #0, r5
  FFF40B11  2134              bne.b   loc_FFF40B45  ; XREF OUT: 0xFFF40B45:loc_FFF40B45
  FFF40B13  F964C801          mov.b   #1, 0C8h[r6]
loc_FFF40B17:
  ; XREF IN: 0xFFF40AFB(Code_Near_Jump)
  FFF40B17  F9656500          mov.w   #0, 0CAh[r6]
  FFF40B1B  397DFD            bsr.w   sub_FFF40898  ; XREF OUT: 0xFFF40898:sub_FFF40898
  FFF40B1E  3F6601            rtsd    #4, r6-r6
loc_FFF40B21:
  ; XREF IN: 0xFFF40AF4(Code_Near_Jump)
  FFF40B21  F964C600          mov.b   #0, 0C6h[r6]
  FFF40B25  6101              cmp     #0, r1
  FFF40B27  211E              bne.b   loc_FFF40B45  ; XREF OUT: 0xFFF40B45:loc_FFF40B45
  FFF40B29  5965C8            movu.b  0C8h[r6], r5
  FFF40B2C  6115              cmp     #1, r5
  FFF40B2E  2117              bne.b   loc_FFF40B45  ; XREF OUT: 0xFFF40B45:loc_FFF40B45
  FFF40B30  B06C              movu.b  1[r6], r4
  FFF40B32  5D6565            movu.w  0CAh[r6], r5
  FFF40B35  6114              cmp     #1, r4
  FFF40B37  1D                bne.s   loc_FFF40B3C  ; XREF OUT: 0xFFF40B3C:loc_FFF40B3C
  FFF40B38  6165              cmp     #6, r5
  FFF40B3A  2207              bgeu.b  loc_FFF40B41  ; XREF OUT: 0xFFF40B41:loc_FFF40B41
loc_FFF40B3C:
  ; XREF IN: 0xFFF40B37(Code_Near_Jump)
  FFF40B3C  75554B            cmp     #4Bh, r5 ; 'K'
  FFF40B3F  2306              bltu.b  loc_FFF40B45  ; XREF OUT: 0xFFF40B45:loc_FFF40B45
loc_FFF40B41:
  ; XREF IN: 0xFFF40B3A(Code_Near_Jump)
  FFF40B41  F964C800          mov.b   #0, 0C8h[r6]
loc_FFF40B45:
  ; XREF IN: 0xFFF40AAB(Code_Near_Jump), 0xFFF40AB6(Code_Near_Jump), 0xFFF40B0A(Code_Near_Jump), 0xFFF40B11(Code_Near_Jump), 0xFFF40B27(Code_Near_Jump), 0xFFF40B2E(Code_Near_Jump), 0xFFF40B3F(Code_Near_Jump)
  FFF40B45  3F6601            rtsd    #4, r6-r6
