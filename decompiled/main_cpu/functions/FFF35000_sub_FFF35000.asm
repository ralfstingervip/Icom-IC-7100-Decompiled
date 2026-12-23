; ============================================================================
; Function: sub_FFF35000
; Address:  0xFFF35000 - 0xFFF35081 (size=129 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF35139 (sub_FFF35127) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AB9A (sub_FFF1AB9A) [Code_Near_Call]
; ============================================================================

sub_FFF35000:
  ; XREF IN: 0xFFF35139(Code_Near_Call)
  FFF35000  7EA6              push.l  r6
  FFF35002  FB42C0B10000      mov.l   #byte_B1C0, r4  ; XREF OUT: 0x0000B1C0:byte_B1C0
  FFF35008  5845              movu.b  [r4], r5
  FFF3500A  6105              cmp     #0, r5
  FFF3500C  2072              beq.b   loc_FFF3507E  ; XREF OUT: 0xFFF3507E:loc_FFF3507E
  FFF3500E  FBF2C3B10000      mov.l   #byte_B1C3, r15  ; XREF OUT: 0x0000B1C3:byte_B1C3
  FFF35014  58F5              movu.b  [r15], r5
  FFF35016  6105              cmp     #0, r5
  FFF35018  15                beq.s   loc_FFF3501D  ; XREF OUT: 0xFFF3501D:loc_FFF3501D
  FFF35019  6015              sub     #1, r5
  FFF3501B  C3F5              mov.b   r5, [r15]
loc_FFF3501D:
  ; XREF IN: 0xFFF35018(Code_Near_Jump)
  FFF3501D  FB62C1B10000      mov.l   #byte_B1C1, r6  ; XREF OUT: 0x0000B1C1:byte_B1C1
  FFF35023  5864              movu.b  [r6], r4
  FFF35025  6104              cmp     #0, r4
  FFF35027  17                beq.s   loc_FFF3502E  ; XREF OUT: 0xFFF3502E:loc_FFF3502E
  FFF35028  6114              cmp     #1, r4
  FFF3502A  201C              beq.b   loc_FFF35046  ; XREF OUT: 0xFFF35046:loc_FFF35046
  FFF3502C  2E52              bra.b   loc_FFF3507E  ; XREF OUT: 0xFFF3507E:loc_FFF3507E
loc_FFF3502E:
  ; XREF IN: 0xFFF35027(Code_Near_Jump)
  FFF3502E  5B55              movu.b  r5, r5
  FFF35030  6105              cmp     #0, r5
  FFF35032  214C              bne.b   loc_FFF3507E  ; XREF OUT: 0xFFF3507E:loc_FFF3507E
  FFF35034  FB42C2B10000      mov.l   #byte_B1C2, r4  ; XREF OUT: 0x0000B1C2:byte_B1C2
  FFF3503A  F84400            mov.b   #0, [r4]
  FFF3503D  F86401            mov.b   #1, [r6]
  FFF35040  F8F4C8            mov.b   #-38h, [r15]
  FFF35043  3F6601            rtsd    #4, r6-r6
loc_FFF35046:
  ; XREF IN: 0xFFF3502A(Code_Near_Jump)
  FFF35046  FB4294B10000      mov.l   #byte_B194, r4  ; XREF OUT: 0x0000B194:byte_B194
  FFF3504C  5841              movu.b  [r4], r1
  FFF3504E  FB3204CBF8FF      mov.l   #unk_FFF8CB04, r3  ; XREF OUT: 0xFFF8CB04:unk_FFF8CB04
  FFF35054  FB22E4CAF8FF      mov.l   #unk_FFF8CAE4, r2  ; XREF OUT: 0xFFF8CAE4:unk_FFF8CAE4
  FFF3505A  754410            mov.l   #10h, r4
  FFF3505D  053D5BFE          bsr.a   sub_FFF1AB9A  ; XREF OUT: 0xFFF1AB9A:sub_FFF1AB9A
  FFF35061  FB42C2B10000      mov.l   #byte_B1C2, r4  ; XREF OUT: 0x0000B1C2:byte_B1C2
  FFF35067  5845              movu.b  [r4], r5
  FFF35069  5B11              movu.b  r1, r1
  FFF3506B  FC1315            max     r1, r5
  FFF3506E  FBF2C3B10000      mov.l   #byte_B1C3, r15  ; XREF OUT: 0x0000B1C3:byte_B1C3
  FFF35074  C345              mov.b   r5, [r4]
  FFF35076  58F5              movu.b  [r15], r5
  FFF35078  6105              cmp     #0, r5
  FFF3507A  1C                bne.s   loc_FFF3507E  ; XREF OUT: 0xFFF3507E:loc_FFF3507E
  FFF3507B  F86402            mov.b   #2, [r6]
loc_FFF3507E:
  ; XREF IN: 0xFFF3500C(Code_Near_Jump), 0xFFF3502C(Code_Near_Jump), 0xFFF35032(Code_Near_Jump), 0xFFF3507A(Code_Near_Jump)
  FFF3507E  3F6601            rtsd    #4, r6-r6
