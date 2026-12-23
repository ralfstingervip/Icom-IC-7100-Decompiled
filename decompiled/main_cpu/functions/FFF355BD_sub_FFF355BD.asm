; ============================================================================
; Function: sub_FFF355BD
; Address:  0xFFF355BD - 0xFFF3560A (size=77 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF35823 (sub_FFF357DF) [Code_Near_Call]
;   <- 0xFFF35861 (sub_FFF35855) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF356AF (sub_FFF356AF) [Code_Near_Call]
;   -> 0xFFF356B7 (sub_FFF356B7) [Code_Near_Call]
;   -> 0xFFF35752 (sub_FFF35752) [Code_Near_Call]
;   -> 0xFFF1AB9A (sub_FFF1AB9A) [Code_Near_Jump]
; ============================================================================

sub_FFF355BD:
  ; XREF IN: 0xFFF35823(Code_Near_Call), 0xFFF35861(Code_Near_Call), 0xFFF85E54(Data_Offset)
  FFF355BD  6E68              pushm   r6-r8
  FFF355BF  FB42E8D50000      mov.l   #byte_D5E8, r4  ; XREF OUT: 0x0000D5E8:byte_D5E8
  FFF355C5  5843              movu.b  [r4], r3
  FFF355C7  FB52DE73F8FF      mov.l   #unk_FFF873DE, r5  ; XREF OUT: 0xFFF873DE:unk_FFF873DE
  FFF355CD  6C43              shll    #4, r3
  FFF355CF  FEC358            movu.b  [r3, r5], r8
  FFF355D2  FB522C340000      mov.l   #byte_342C, r5  ; XREF OUT: 0x0000342C:byte_342C
  FFF355D8  FED856            movu.w  [r8, r5], r6
  FFF355DB  39D400            bsr.w   sub_FFF356AF  ; XREF OUT: 0xFFF356AF:sub_FFF356AF
  FFF355DE  EF17              mov.l   r1, r7
  FFF355E0  39D700            bsr.w   sub_FFF356B7  ; XREF OUT: 0xFFF356B7:sub_FFF356B7
  FFF355E3  EF14              mov.l   r1, r4
  FFF355E5  FB12DFD40000      mov.l   #byte_D4DF, r1  ; XREF OUT: 0x0000D4DF:byte_D4DF
  FFF355EB  6C38              shll    #3, r8
  FFF355ED  4B81              add     r8, r1
  FFF355EF  EF62              mov.l   r6, r2
  FFF355F1  EF73              mov.l   r7, r3
  FFF355F3  395F01            bsr.w   sub_FFF35752  ; XREF OUT: 0xFFF35752:sub_FFF35752
  FFF355F6  FB3268CAF8FF      mov.l   #unk_FFF8CA68, r3  ; XREF OUT: 0xFFF8CA68:unk_FFF8CA68
  FFF355FC  FB2254CAF8FF      mov.l   #unk_FFF8CA54, r2  ; XREF OUT: 0xFFF8CA54:unk_FFF8CA54
  FFF35602  66A4              mov.l   #0Ah, r4
  FFF35604  6F68              popm    r6-r8
  FFF35606  049455FE          bra.a   sub_FFF1AB9A  ; XREF OUT: 0xFFF1AB9A:sub_FFF1AB9A
