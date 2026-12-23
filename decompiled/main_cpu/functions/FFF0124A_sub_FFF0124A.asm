; ============================================================================
; Function: sub_FFF0124A
; Address:  0xFFF0124A - 0xFFF012C8 (size=126 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF01049 (sub_FFF00FC0) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF00A10 (sub_FFF00A10) [Code_Near_Call]
;   -> 0xFFF016DC (sub_FFF016DC) [Code_Near_Call]
;   -> 0xFFF016B8 (sub_FFF016B8) [Code_Near_Call]
;   -> 0xFFF008E1 (sub_FFF008E1) [Code_Near_Call]
;   -> 0xFFF009CB (sub_FFF0097A) [Code_Near_Jump]
; ============================================================================

sub_FFF0124A:
  ; XREF IN: 0xFFF01049(Code_Near_Call)
  FFF0124A  7EA6              push.l  r6
  FFF0124C  6E89              pushm   r8-r9
  FFF0124E  FB52B0350100      mov.l   #byte_135B0, r5  ; XREF OUT: 0x000135B0:byte_135B0
  FFF01254  5854              movu.b  [r5], r4
  FFF01256  FB3204360100      mov.l   #byte_13604, r3  ; XREF OUT: 0x00013604:byte_13604
  FFF0125C  5B11              movu.b  r1, r1
  FFF0125E  FEC135            movu.b  [r1, r3], r5
  FFF01261  7149FF            add     #-1, r4, r9
  FFF01264  5B99              movu.b  r9, r9
  FFF01266  7C05              btst    #0, r5
  FFF01268  204C              beq.b   loc_FFF012B4  ; XREF OUT: 0xFFF012B4:loc_FFF012B4
  FFF0126A  FB326A17F0FF      mov.l   #unk_FFF0176A, r3  ; XREF OUT: 0xFFF0176A:unk_FFF0176A
  FFF01270  4434              cmp     [r3], r4
  FFF01272  2A42              bgt.b   loc_FFF012B4  ; XREF OUT: 0xFFF012B4:loc_FFF012B4
  FFF01274  FB82C4340100      mov.l   #byte_134C4, r8  ; XREF OUT: 0x000134C4:byte_134C4
  FFF0127A  EF81              mov.l   r8, r1
  FFF0127C  0594F7FF          bsr.a   sub_FFF00A10  ; XREF OUT: 0xFFF00A10:sub_FFF00A10
  FFF01280  EF1F              mov.l   r1, r15
  FFF01282  7551FF            cmp     #-1, r1
  FFF01285  202F              beq.b   loc_FFF012B4  ; XREF OUT: 0xFFF012B4:loc_FFF012B4
  FFF01287  7546FF            mov.l   #-1, r6
  FFF0128A  EFF4              mov.l   r15, r4
loc_FFF0128C:
  ; XREF IN: 0xFFF012A4(Code_Near_Jump)
  FFF0128C  4749              cmp     r4, r9
  FFF0128E  2B10              ble.b   loc_FFF0129E  ; XREF OUT: 0xFFF0129E:loc_FFF0129E
  FFF01290  EFF2              mov.l   r15, r2
  FFF01292  EF81              mov.l   r8, r1
  FFF01294  EFF6              mov.l   r15, r6
  FFF01296  05460400          bsr.a   sub_FFF016DC  ; XREF OUT: 0xFFF016DC:sub_FFF016DC
  FFF0129A  EF1F              mov.l   r1, r15
  FFF0129C  EF14              mov.l   r1, r4
loc_FFF0129E:
  ; XREF IN: 0xFFF0128E(Code_Near_Jump)
  FFF0129E  7551FF            cmp     #-1, r1
  FFF012A1  15                beq.s   loc_FFF012A6  ; XREF OUT: 0xFFF012A6:loc_FFF012A6
  FFF012A2  4749              cmp     r4, r9
  FFF012A4  2AE8              bgt.b   loc_FFF0128C  ; XREF OUT: 0xFFF0128C:loc_FFF0128C
loc_FFF012A6:
  ; XREF IN: 0xFFF012A1(Code_Near_Jump)
  FFF012A6  EF81              mov.l   r8, r1
  FFF012A8  EF92              mov.l   r9, r2
  FFF012AA  EFF4              mov.l   r15, r4
  FFF012AC  5B63              movu.b  r6, r3
  FFF012AE  050A0400          bsr.a   sub_FFF016B8  ; XREF OUT: 0xFFF016B8:sub_FFF016B8
  FFF012B2  2E0E              bra.b   loc_FFF012C0  ; XREF OUT: 0xFFF012C0:loc_FFF012C0
loc_FFF012B4:
  ; XREF IN: 0xFFF01268(Code_Near_Jump), 0xFFF01272(Code_Near_Jump), 0xFFF01285(Code_Near_Jump)
  FFF012B4  FB12C4340100      mov.l   #byte_134C4, r1  ; XREF OUT: 0x000134C4:byte_134C4
  FFF012BA  EF92              mov.l   r9, r2
  FFF012BC  0525F6FF          bsr.a   sub_FFF008E1  ; XREF OUT: 0xFFF008E1:sub_FFF008E1
loc_FFF012C0:
  ; XREF IN: 0xFFF012B2(Code_Near_Jump)
  FFF012C0  6F89              popm    r8-r9
  FFF012C2  7EB6              pop     r6
  FFF012C4  0407F7FF          bra.a   loc_FFF009CB  ; XREF OUT: 0xFFF009CB:loc_FFF009CB
