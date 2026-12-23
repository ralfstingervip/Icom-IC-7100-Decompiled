; ============================================================================
; Function: sub_FFF55069
; Address:  0xFFF55069 - 0xFFF55093 (size=42 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF09585 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF550AB (sub_FFF5509B) [Code_Near_Jump]
;   <- 0xFFF550BA (sub_FFF550AD) [Code_Near_Jump]
;   <- 0xFFF55661 (sub_FFF55657) [Code_Near_Call]
;   <- 0xFFF556AF (sub_FFF5566A) [Code_Near_Call]
;   <- 0xFFF55709 (sub_FFF556B8) [Code_Near_Call]
;   <- 0xFFF55E8D (sub_FFF55E6A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5589B (sub_FFF5589B) [Code_Near_Call]
; ============================================================================

sub_FFF55069:
  ; XREF IN: 0xFFF09585(Code_Near_Call), 0xFFF550AB(Code_Near_Jump), 0xFFF550BA(Code_Near_Jump), 0xFFF55661(Code_Near_Call), 0xFFF556AF(Code_Near_Call), 0xFFF55709(Code_Near_Call), 0xFFF55E8D(Code_Near_Call)
  FFF55069  393208            bsr.w   sub_FFF5589B  ; XREF OUT: 0xFFF5589B:sub_FFF5589B
  FFF5506C  6111              cmp     #1, r1
  FFF5506E  2014              beq.b   loc_FFF55082  ; XREF OUT: 0xFFF55082:loc_FFF55082
  FFF55070  6121              cmp     #2, r1
  FFF55072  2010              beq.b   loc_FFF55082  ; XREF OUT: 0xFFF55082:loc_FFF55082
  FFF55074  6131              cmp     #3, r1
  FFF55076  200C              beq.b   loc_FFF55082  ; XREF OUT: 0xFFF55082:loc_FFF55082
  FFF55078  6141              cmp     #4, r1
  FFF5507A  10                beq.s   loc_FFF55082  ; XREF OUT: 0xFFF55082:loc_FFF55082
  FFF5507B  6151              cmp     #5, r1
  FFF5507D  15                beq.s   loc_FFF55082  ; XREF OUT: 0xFFF55082:loc_FFF55082
  FFF5507E  6161              cmp     #6, r1
  FFF55080  2112              bne.b   loc_FFF55092  ; XREF OUT: 0xFFF55092:loc_FFF55092
loc_FFF55082:
  ; XREF IN: 0xFFF5506E(Code_Near_Jump), 0xFFF55072(Code_Near_Jump), 0xFFF55076(Code_Near_Jump), 0xFFF5507A(Code_Near_Jump), 0xFFF5507D(Code_Near_Jump)
  FFF55082  6011              sub     #1, r1
  FFF55084  FB427876F8FF      mov.l   #byte_FFF87678, r4; BE32 fn -> 0xFFF55A86  ; XREF OUT: 0xFFF87678:byte_FFF87678
  FFF5508A  6C21              shll    #2, r1
  FFF5508C  4B14              add     r1, r4
  FFF5508E  EC45              mov.l   [r4], r5
  FFF55090  7F05              jmp     r5
loc_FFF55092:
  ; XREF IN: 0xFFF55080(Code_Near_Jump)
  FFF55092  02                rts
