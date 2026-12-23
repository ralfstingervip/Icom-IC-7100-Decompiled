; ============================================================================
; Function: sub_FFF3B2CC
; Address:  0xFFF3B2CC - 0xFFF3B325 (size=89 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF3B392 (sub_FFF3B383) [Code_Near_Jump]
;   <- 0xFFF556B4 (sub_FFF5566A) [Code_Near_Jump]
;   <- 0xFFF5570C (sub_FFF556B8) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF54FF6 (sub_FFF54FF6) [Code_Near_Call]
;   -> 0xFFF559A0 (sub_FFF559A0) [Code_Near_Call]
;   -> 0xFFF559A9 (sub_FFF559A9) [Code_Near_Call]
;   -> 0xFFF5589B (sub_FFF5589B) [Code_Near_Call]
;   -> 0xFFF55953 (sub_FFF55953) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF3B2CC:
  ; XREF IN: 0xFFF86A60(Data_Offset)
  FFF3B2CC  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B2D2  5845              movu.b  [r4], r5
  FFF3B2D4  6105              cmp     #0, r5
  FFF3B2D6  1D                bne.s   loc_FFF3B2DB  ; XREF OUT: 0xFFF3B2DB:loc_FFF3B2DB
  FFF3B2D7  051F9D01          bsr.a   sub_FFF54FF6  ; XREF OUT: 0xFFF54FF6:sub_FFF54FF6
loc_FFF3B2DB:
  ; XREF IN: 0xFFF3B2D6(Code_Near_Jump), 0xFFF3B392(Code_Near_Jump), 0xFFF556B4(Code_Near_Jump), 0xFFF5570C(Code_Near_Call)
  FFF3B2DB  7EA6              push.l  r6
  FFF3B2DD  05C3A601          bsr.a   sub_FFF559A0  ; XREF OUT: 0xFFF559A0:sub_FFF559A0
  FFF3B2E1  EF16              mov.l   r1, r6
  FFF3B2E3  6101              cmp     #0, r1
  FFF3B2E5  1B                bne.s   loc_FFF3B2E8  ; XREF OUT: 0xFFF3B2E8:loc_FFF3B2E8
  FFF3B2E6  6216              add     #1, r6
loc_FFF3B2E8:
  ; XREF IN: 0xFFF3B2E5(Code_Near_Jump)
  FFF3B2E8  05C1A601          bsr.a   sub_FFF559A9  ; XREF OUT: 0xFFF559A9:sub_FFF559A9
  FFF3B2EC  FB5228340000      mov.l   #byte_3428, r5  ; XREF OUT: 0x00003428:byte_3428
  FFF3B2F2  D351              mov.w   r1, [r5]
  FFF3B2F4  7165FF            add     #-1, r6, r5
  FFF3B2F7  FB622A340000      mov.l   #byte_342A, r6  ; XREF OUT: 0x0000342A:byte_342A
  FFF3B2FD  D365              mov.w   r5, [r6]
  FFF3B2FF  059CA501          bsr.a   sub_FFF5589B  ; XREF OUT: 0xFFF5589B:sub_FFF5589B
  FFF3B303  6131              cmp     #3, r1
  FFF3B305  1F                bne.s   loc_FFF3B30C  ; XREF OUT: 0xFFF3B30C:loc_FFF3B30C
  FFF3B306  5C65              movu.w  [r6], r5
  FFF3B308  6215              add     #1, r5
  FFF3B30A  D365              mov.w   r5, [r6]
loc_FFF3B30C:
  ; XREF IN: 0xFFF3B305(Code_Near_Jump)
  FFF3B30C  0547A601          bsr.a   sub_FFF55953  ; XREF OUT: 0xFFF55953:sub_FFF55953
  FFF3B310  6111              cmp     #1, r1
  FFF3B312  1F                bne.s   loc_FFF3B319  ; XREF OUT: 0xFFF3B319:loc_FFF3B319
  FFF3B313  5C65              movu.w  [r6], r5
  FFF3B315  6215              add     #1, r5
  FFF3B317  D365              mov.w   r5, [r6]
loc_FFF3B319:
  ; XREF IN: 0xFFF3B312(Code_Near_Jump)
  FFF3B319  6611              mov.l   #1, r1
  FFF3B31B  059205FF          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF3B31F  7EB6              pop     r6
  FFF3B321  04C440FD          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
