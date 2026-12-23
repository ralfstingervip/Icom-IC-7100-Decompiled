; ============================================================================
; Function: sub_FFF7170F
; Address:  0xFFF7170F - 0xFFF71742 (size=51 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF79CD4 (sub_FFF79C3D) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF70E79 (sub_FFF70E79) [Code_Near_Call]
;   -> 0xFFF703CC (sub_FFF703CC) [Code_Near_Call]
;   -> 0xFFF70E8D (sub_FFF70E8D) [Code_Near_Call]
;   -> 0xFFF70245 (sub_FFF70245) [Code_Near_Call]
; ============================================================================

sub_FFF7170F:
  ; XREF IN: 0xFFF79CD4(Code_Near_Call)
  FFF7170F  7EA6              push.l  r6
  FFF71711  5B16              movu.b  r1, r6
  FFF71713  FB328ED3F9FF      mov.l   #unk_FFF9D38E, r3  ; XREF OUT: 0xFFF9D38E:unk_FFF9D38E
  FFF71719  4436              cmp     [r3], r6
  FFF7171B  2817              bge.b   loc_FFF71732  ; XREF OUT: 0xFFF71732:loc_FFF71732
  FFF7171D  055CF7FF          bsr.a   sub_FFF70E79  ; XREF OUT: 0xFFF70E79:sub_FFF70E79
  FFF71721  EF61              mov.l   r6, r1
  FFF71723  05A9ECFF          bsr.a   sub_FFF703CC  ; XREF OUT: 0xFFF703CC:sub_FFF703CC
  FFF71727  EF61              mov.l   r6, r1
  FFF71729  0564F7FF          bsr.a   sub_FFF70E8D  ; XREF OUT: 0xFFF70E8D:sub_FFF70E8D
  FFF7172D  6601              mov.l   #0, r1
  FFF7172F  3F6601            rtsd    #4, r6-r6
loc_FFF71732:
  ; XREF IN: 0xFFF7171B(Code_Near_Jump)
  FFF71732  FB1200C120C0      mov.l   #-3FDF3F00h, r1
  FFF71738  050DEBFF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF7173C  FB16FF            mov.l   #-1, r1
  FFF7173F  3F6601            rtsd    #4, r6-r6
