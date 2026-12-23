; ============================================================================
; Function: sub_FFF391E0
; Address:  0xFFF391E0 - 0xFFF3920F (size=47 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2339E (sub_FFF2338B) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF3A9FB (sub_FFF3A9FB) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF391E0:
  ; XREF IN: 0xFFF2339E(Code_Near_Call), 0xFFF8169C(Data_Offset), 0xFFF816CC(Data_Offset), 0xFFF816FC(Data_Offset)
  FFF391E0  7EA6              push.l  r6
  FFF391E2  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF391E8  5844              movu.b  [r4], r4
  FFF391EA  FB5224FEF7FF      mov.l   #unk_FFF7FE24, r5  ; XREF OUT: 0xFFF7FE24:unk_FFF7FE24
  FFF391F0  751430            mul     #30h, r4 ; '0'
  FFF391F3  4B45              add     r4, r5
  FFF391F5  EC54              mov.l   [r5], r4
  FFF391F7  EF16              mov.l   r1, r6
  FFF391F9  5841              movu.b  [r4], r1
  FFF391FB  05001800          bsr.a   sub_FFF3A9FB  ; XREF OUT: 0xFFF3A9FB:sub_FFF3A9FB
  FFF391FF  C361              mov.b   r1, [r6]
  FFF39201  FB123A74F3FF      mov.l   #sub_FFF3743A, r1  ; XREF OUT: 0xFFF3743A:sub_FFF3743A
  FFF39207  3955E3            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF3920A  6611              mov.l   #1, r1
  FFF3920C  3F6601            rtsd    #4, r6-r6
