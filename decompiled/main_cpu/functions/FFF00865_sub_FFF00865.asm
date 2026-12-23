; ============================================================================
; Function: sub_FFF00865
; Address:  0xFFF00865 - 0xFFF008A2 (size=61 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF008D9 (sub_FFF008A2) [Code_Near_Call]
;   <- 0xFFF00EAD (sub_FFF00E04) [Code_Near_Call]
;   <- 0xFFF01043 (sub_FFF00FC0) [Code_Near_Call]
;   <- 0xFFF010CE (sub_FFF0107E) [Code_Near_Call]
;   <- 0xFFF0110B (sub_FFF010DA) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF00846 (sub_FFF00846) [Code_Near_Jump]
; ============================================================================

sub_FFF00865:
  ; XREF IN: 0xFFF008D9(Code_Near_Call), 0xFFF00EAD(Code_Near_Call), 0xFFF01043(Code_Near_Call), 0xFFF010CE(Code_Near_Call), 0xFFF0110B(Code_Near_Call)
  FFF00865  5B11              movu.b  r1, r1
  FFF00867  FB52B0350100      mov.l   #byte_135B0, r5  ; XREF OUT: 0x000135B0:byte_135B0
  FFF0086D  FB326A17F0FF      mov.l   #unk_FFF0176A, r3  ; XREF OUT: 0xFFF0176A:unk_FFF0176A
  FFF00873  FE0152            mov.b   r2, [r1, r5]
  FFF00876  4431              cmp     [r3], r1
  FFF00878  2B0A              ble.b   loc_FFF00882  ; XREF OUT: 0xFFF00882:loc_FFF00882
  FFF0087A  FB12A8340100      mov.l   #byte_134A8, r1  ; XREF OUT: 0x000134A8:byte_134A8
  FFF00880  2EC6              bra.b   sub_FFF00846  ; XREF OUT: 0xFFF00846:sub_FFF00846
loc_FFF00882:
  ; XREF IN: 0xFFF00878(Code_Near_Jump)
  FFF00882  7114FF            add     #-1, r1, r4
  FFF00885  FB22BC350100      mov.l   #byte_135BC, r2  ; XREF OUT: 0x000135BC:byte_135BC
  FFF0088B  FD8345            shlr    #3, r4, r5
  FFF0088E  4B52              add     r5, r2
  FFF00890  FB127817F0FF      mov.l   #unk_FFF01778, r1  ; XREF OUT: 0xFFF01778:unk_FFF01778
  FFF00896  6474              and     #7, r4
  FFF00898  5823              movu.b  [r2], r3
  FFF0089A  FEC415            movu.b  [r4, r1], r5
  FFF0089D  5353              and     r5, r3
  FFF0089F  C323              mov.b   r3, [r2]
  FFF008A1  02                rts
