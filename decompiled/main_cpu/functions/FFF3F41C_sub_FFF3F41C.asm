; ============================================================================
; Function: sub_FFF3F41C
; Address:  0xFFF3F41C - 0xFFF3F446 (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3F2F0 (sub_FFF3F28A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3F3F3 (sub_FFF3F3F3) [Code_Near_Call]
; ============================================================================

sub_FFF3F41C:
  ; XREF IN: 0xFFF3F2F0(Code_Near_Call)
  FFF3F41C  7EA6              push.l  r6
  FFF3F41E  FB42BFD30000      mov.l   #byte_D3BF, r4  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF3F424  EC46              mov.l   [r4], r6
  FFF3F426  39CDFF            bsr.w   sub_FFF3F3F3  ; XREF OUT: 0xFFF3F3F3:sub_FFF3F3F3
  FFF3F429  FB42BFD30000      mov.l   #byte_D3BF, r4  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF3F42F  B14D              movu.b  5[r4], r5
  FFF3F431  6DD5              shll    #1Dh, r5
  FFF3F433  69E5              shlr    #1Eh, r5
  FFF3F435  5B54              movu.b  r5, r4
  FFF3F437  6124              cmp     #2, r4
  FFF3F439  1C                bne.s   loc_FFF3F43D  ; XREF OUT: 0xFFF3F43D:loc_FFF3F43D
  FFF3F43A  EF15              mov.l   r1, r5
  FFF3F43C  0C                bra.s   loc_FFF3F440  ; XREF OUT: 0xFFF3F440:loc_FFF3F440
loc_FFF3F43D:
  ; XREF IN: 0xFFF3F439(Code_Near_Jump)
  FFF3F43D  FC0715            neg     r1, r5
loc_FFF3F440:
  ; XREF IN: 0xFFF3F43C(Code_Near_Jump)
  FFF3F440  FF2165            add     r6, r5, r1
  FFF3F443  3F6601            rtsd    #4, r6-r6
