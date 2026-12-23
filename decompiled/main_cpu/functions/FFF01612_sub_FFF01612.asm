; ============================================================================
; Function: sub_FFF01612
; Address:  0xFFF01612 - 0xFFF01673 (size=97 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF01076 (sub_FFF01050) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0143F (sub_FFF0143F) [Code_Near_Call]
; ============================================================================

sub_FFF01612:
  ; XREF IN: 0xFFF01076(Code_Near_Call)
  FFF01612  7EA6              push.l  r6
  FFF01614  FB526A17F0FF      mov.l   #unk_FFF0176A, r5  ; XREF OUT: 0xFFF0176A:unk_FFF0176A
  FFF0161A  5854              movu.b  [r5], r4
  FFF0161C  5B16              movu.b  r1, r6
  FFF0161E  4746              cmp     r4, r6
  FFF01620  2A23              bgt.b   loc_FFF01643  ; XREF OUT: 0xFFF01643:loc_FFF01643
  FFF01622  7165FF            add     #-1, r6, r5
  FFF01625  FB22BC350100      mov.l   #byte_135BC, r2  ; XREF OUT: 0x000135BC:byte_135BC
  FFF0162B  FD8354            shlr    #3, r5, r4
  FFF0162E  4B42              add     r4, r2
  FFF01630  FB127817F0FF      mov.l   #unk_FFF01778, r1  ; XREF OUT: 0xFFF01778:unk_FFF01778
  FFF01636  6475              and     #7, r5
  FFF01638  5823              movu.b  [r2], r3
  FFF0163A  FEC514            movu.b  [r5, r1], r4
  FFF0163D  5343              and     r4, r3
  FFF0163F  C323              mov.b   r3, [r2]
  FFF01641  2E13              bra.b   loc_FFF01654  ; XREF OUT: 0xFFF01654:loc_FFF01654
loc_FFF01643:
  ; XREF IN: 0xFFF01620(Code_Near_Jump)
  FFF01643  FF0246            sub     r4, r6, r2
  FFF01646  6012              sub     #1, r2
  FFF01648  FB12A8340100      mov.l   #byte_134A8, r1  ; XREF OUT: 0x000134A8:byte_134A8
  FFF0164E  5B22              movu.b  r2, r2
  FFF01650  05EFFDFF          bsr.a   sub_FFF0143F  ; XREF OUT: 0xFFF0143F:sub_FFF0143F
loc_FFF01654:
  ; XREF IN: 0xFFF01641(Code_Near_Jump)
  FFF01654  FB22B1350100      mov.l   #byte_135B1, r2  ; XREF OUT: 0x000135B1:byte_135B1
  FFF0165A  4B62              add     r6, r2
  FFF0165C  7125FF            add     #-1, r2, r5
  FFF0165F  5853              movu.b  [r5], r3
  FFF01661  7C03              btst    #0, r3
  FFF01663  10                beq.s   loc_FFF0166B  ; XREF OUT: 0xFFF0166B:loc_FFF0166B
  FFF01664  7A03              bclr    #0, r3
  FFF01666  7125FF            add     #-1, r2, r5
  FFF01669  C353              mov.b   r3, [r5]
loc_FFF0166B:
  ; XREF IN: 0xFFF01663(Code_Near_Jump)
  FFF0166B  7823              bset    #2, r3
  FFF0166D  FD2423            mov.b   r3, [-r2]
  FFF01670  3F6601            rtsd    #4, r6-r6
